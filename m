From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: build with cmake, fixes cross compilation
Date: Mon, 03 Oct 2022 01:44:50 +0000
Message-ID: <193886.c1264823672@nixpkgs.nixlore.dev>
In-Reply-To: <193886@nixpkgs.nixlore.dev>
References: <193886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193886#issuecomment-1264823672
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xiph/flac/blob/2440e19a733f045e50cd7f3dbd706b9ed98fc5ef/configure.ac#L508 sets `-O3`, while it's missing from the cmake build system. AVX is on by default in cmake, ruling out that possibility.
