From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Scons: refactor
Date: Sat, 07 Oct 2023 01:05:28 +0000
Message-ID: <253347.c1751539545@nixpkgs.nixlore.dev>
In-Reply-To: <253347@nixpkgs.nixlore.dev>
References: <253347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253347#issuecomment-1751539545
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> scons does not pass any os environment by default, some variables(like `NIX_CFLAGS_COMPILE`) important to cc-wrapper are also ignored. Hope this problem can be solved, otherwise many packages require patching to build

maybe it requires a setup hook that compiles absolutely all environment vars?
