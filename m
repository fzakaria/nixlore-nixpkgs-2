From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: init at 2.2.8
Date: Thu, 26 Nov 2020 22:28:27 +0000
Message-ID: <105087.rc531241648@nixpkgs.nixlore.dev>
In-Reply-To: <105087.rc531241127@nixpkgs.nixlore.dev>
References: <105087@nixpkgs.nixlore.dev> <105087.rc531241127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105087#discussion_r531241648
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  preFixup = ''
> +    mkdir $out/bin
> +    ln -s $out/lsdlsrb2 $out/bin/srb2
> +  '';
> +
> +  meta = with lib; {
> +    description = "Sonic Robo Blast 2 is a 3D Sonic the Hedgehog fangame based on a modified version of Doom Legacy.";

Yeah I'm unsure about how all of this should be named, since it's pretty much everywhere referred to as sbr2, except for the GitHub description, where I copied this from.
