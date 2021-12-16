From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.2 -> 6.3
Date: Thu, 16 Dec 2021 07:58:03 +0000
Message-ID: <146685.c995527645@nixpkgs.nixlore.dev>
In-Reply-To: <146685@nixpkgs.nixlore.dev>
References: <146685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146685#issuecomment-995527645
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All known failures are sorted out. Ready for `staging`.

The one exception is `haskellPackages.ncurses`: https://github.com/NixOS/nixpkgs/pull/148629. We'll give upstream a few days before marking it and it's reverse depends broken.
