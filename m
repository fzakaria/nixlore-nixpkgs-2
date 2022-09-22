From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Thu, 22 Sep 2022 21:34:49 +0000
Message-ID: <190682.rc978103501@nixpkgs.nixlore.dev>
In-Reply-To: <190682.rc976791542@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.rc976791542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r978103501
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p "$out/share/"; cp -v ../COPYRIGHT $out/share/;
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "LDMud is a gamedriver for LPMuds. (LPC compiler, interpreter and runtime environment.)";

Thanks, fixed in e651f31
