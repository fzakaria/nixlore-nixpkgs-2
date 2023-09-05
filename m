From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Scons: refactor
Date: Tue, 05 Sep 2023 03:42:58 +0000
Message-ID: <253347.c1705904552@nixpkgs.nixlore.dev>
In-Reply-To: <253347@nixpkgs.nixlore.dev>
References: <253347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253347#issuecomment-1705904552
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scons does not pass any os environment by default,   some  variables(like `NIX_CFLAGS_COMPILE`) important to cc-wrapper are also ignored.  Hope this problem can be solved, otherwise many packages require patching to build
