From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunwind: 1.4.0 -> 1.6.2
Date: Wed, 01 Dec 2021 02:07:22 +0000
Message-ID: <147665.c983214750@nixpkgs.nixlore.dev>
In-Reply-To: <147665@nixpkgs.nixlore.dev>
References: <147665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147665#issuecomment-983214750
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed some evaluation failures when running nixpkgs-review, after the rebase it seems to run fine.
Turned out to be not related to the rebase, but nixpkgs-review reusing ofborg evaluation and build results.
