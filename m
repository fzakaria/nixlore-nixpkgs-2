From: "EvanPiro" <EvanPiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Postgrest Service
Date: Mon, 26 Sep 2022 16:23:02 +0000
Message-ID: <191201.rc980261699@nixpkgs.nixlore.dev>
In-Reply-To: <191201.rc972828483@nixpkgs.nixlore.dev>
References: <191201@nixpkgs.nixlore.dev> <191201.rc972828483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191201#discussion_r980261699
X-GitHub-Login: EvanPiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/postgrest.nix b/nixos/modules/services/networking/postgrest.nix
> @@ -0,0 +1,103 @@
> [...]
> +    postgresPassword = mkOption {
> +      type = types.string;
> +      default = "";
> +      example = "password";
> +      description = ''
> +        Password for postgres admin.
> +      '';
> +    };

Would it suffice to leave this as is and put the onus on the user of the module to securely pass the credentials however they prefer?
