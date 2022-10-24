From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netdata: remove judy from buildInputs as it is vendored by upstream
Date: Mon, 24 Oct 2022 03:08:45 +0000
Message-ID: <186554.c1288353021@nixpkgs.nixlore.dev>
In-Reply-To: <186554@nixpkgs.nixlore.dev>
References: <186554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186554#issuecomment-1288353021
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: maybe we should add `broken = stdenv.buildPlatform != stdenv.hostPlatform`, to bail out if cross-compiling?
