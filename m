From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.05 Feature Freeze
Date: Sat, 30 Apr 2022 17:54:26 +0000
Message-ID: <167025.c1114027857@nixpkgs.nixlore.dev>
In-Reply-To: <167025@nixpkgs.nixlore.dev>
References: <167025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167025#issuecomment-1114027857
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also really need additional LLVM maintainers as we barely manage to keep things up-to-date and working.
I finally opened a dedicated issue regarding that (this was long overdue): https://github.com/NixOS/nixpkgs/issues/171047
(Sorry for hijacking this issue but this seems relevant in general (LLVM is a [release critical package](https://nixos.github.io/release-wiki/Release-Critical-Packages.html), `llvmPackages_latest` will already be outdated for 22.05 (https://github.com/NixOS/nixpkgs/pull/165701), and it will probably be worse for the next stable release if we don't find additional maintainers.)
