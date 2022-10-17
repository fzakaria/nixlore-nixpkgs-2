From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsx86Darwin: init
Date: Mon, 17 Oct 2022 23:27:44 +0000
Message-ID: <161657.c1281625720@nixpkgs.nixlore.dev>
In-Reply-To: <161657@nixpkgs.nixlore.dev>
References: <161657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161657#issuecomment-1281625720
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may not have been clear enough but pkgsx86Darwin would not be a mixed-arch set. What I meant is that pkgsx86Darwin == pkgs when system == x86_64-darwin and you therefore don't need special handling when using the same Nix expressions for aarch64 and x86.
