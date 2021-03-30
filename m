From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GRUB 0.97 on a VPS
Date: Tue, 30 Mar 2021 02:57:03 +0000
Message-ID: <117669.c809867027@nixpkgs.nixlore.dev>
In-Reply-To: <117669@nixpkgs.nixlore.dev>
References: <117669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117669#issuecomment-809867027
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sorry, I'm not sure what to do with the `.patch` file you linked

@myrheimb I believe @domenkozar suggests to apply it to the Grub 0.97 source code when building, that is, putting it in here (https://github.com/NixOS/nixpkgs/blob/d69579b188482caa773e4a6bfb659933dd4cbfa3/pkgs/tools/misc/grub/default.nix#L11) by changing nixpkgs, or a package `overrideAttrs`.
