From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to Build Qt5 Project
Date: Tue, 11 May 2021 06:26:36 +0000
Message-ID: <122444.c837913111@nixpkgs.nixlore.dev>
In-Reply-To: <122444@nixpkgs.nixlore.dev>
References: <122444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122444#issuecomment-837913111
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Install the Qt5.full and CMake packages

What do you mean by install? Did you install with `nix-env` or did you use `nix-shell`? Note that using nix-env to install build dependencies is wrong: https://nixos.wiki/wiki/FAQ/I_installed_a_library_but_my_compiler_is_not_finding_it._Why%3F
