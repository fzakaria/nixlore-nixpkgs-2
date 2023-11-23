From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to change/override the default clang compiler of stdenv globally?
Date: Thu, 23 Nov 2023 18:42:44 +0000
Message-ID: <101662.c1824814951@nixpkgs.nixlore.dev>
In-Reply-To: <101662@nixpkgs.nixlore.dev>
References: <101662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101662#issuecomment-1824814951
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.wiki/wiki/Using_Clang_instead_of_GCC#Globally.2C_in_a_package_repository_tree

`import <nixpkgs> { config = { replaceStdenv = ({ pkgs }: pkgs.clangStdenv); }; }`
