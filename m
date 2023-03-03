From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Fri, 03 Mar 2023 12:48:41 +0000
Message-ID: <180469.rc1124410264@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc1124350817@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc1124350817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1124410264
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/authelia.nix b/nixos/modules/services/web-servers/authelia.nix
> @@ -0,0 +1,181 @@
> [...]
> +        type = types.str;
> +      };
> +      group = mkOption {
> +        default = "authelia-${name}";
> +        type = types.str;
> +      };
> +
> +      jwtSecretFile = mkOption {

It's also nice to know when you missed setting some, because enabling one might require another.
