From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Wed, 17 Mar 2021 14:00:57 +0000
Message-ID: <100057.rc596045811@nixpkgs.nixlore.dev>
In-Reply-To: <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev> <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#discussion_r596045811
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -136,9 +136,6 @@ let
>            fi
>        fi
>  
> -    ''
> -    + ''
> -      exec "${startplasma-x11}"

`startplasma-x11` defined above should also be removed.
https://github.com/NixOS/nixpkgs/blob/c3e415f68d20424610469e402d41a8cc0b399565/nixos/modules/services/x11/desktop-managers/plasma5.nix#L16
