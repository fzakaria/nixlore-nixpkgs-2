From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vaultwarden: 1.26.0 -> 1.27.0
Date: Tue, 10 Jan 2023 10:16:29 +0000
Message-ID: <207595.rc1065587898@nixpkgs.nixlore.dev>
In-Reply-To: <207595.patch.dc837121ca31@nixpkgs.nixlore.dev>
References: <207595@nixpkgs.nixlore.dev> <207595.patch.dc837121ca31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207595#discussion_r1065587898
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vaultwarden/default.nix b/pkgs/tools/security/vaultwarden/default.nix
> @@ -9,16 +9,16 @@ in
> [...]
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-LPIc1odUBvjVJty3GYYFNhile4XBWMisLUeVtWH6xgE=";
> +    sha256 = "sha256-QvU1Y3syr6PZbTRebbZF4sEzI4lIj1enJe2F/gGfvQM=";
>    };
>  
> -  cargoSha256 = "sha256-IfseODaoqlPNBlVjS+9+rKXAOq29TgULMA/ogmqg0NA=";
> +  cargoSha256 = "sha256-lylRGg5pzJ4sBS3bY4ObMoJ5s5kakMLTtq1VOnmS5HM=";

```suggestion
  cargoHash = "sha256-lylRGg5pzJ4sBS3bY4ObMoJ5s5kakMLTtq1VOnmS5HM=";
```
