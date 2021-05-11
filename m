From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to Build Qt5 Project
Date: Tue, 11 May 2021 18:09:14 +0000
Message-ID: <122444.c838931447@nixpkgs.nixlore.dev>
In-Reply-To: <122444@nixpkgs.nixlore.dev>
References: <122444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122444#issuecomment-838931447
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you:
* uninstall all compilation-related packages from your profile (ie cmake, qt, pkg-config, gcc etc)
* retry compiling inside `nix-shell -p cmake qt5full pkg-config anything_you-might_want`
* provide more concrete reproduction steps by providing example code and actual commands you ran
