From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vaultwarden: 1.26.0 -> 1.27.0
Date: Tue, 10 Jan 2023 12:33:27 +0000
Message-ID: <207595.rc1065731715@nixpkgs.nixlore.dev>
In-Reply-To: <207595.rc1065592524@nixpkgs.nixlore.dev>
References: <207595@nixpkgs.nixlore.dev> <207595.rc1065592524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207595#discussion_r1065731715
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vaultwarden/default.nix b/pkgs/tools/security/vaultwarden/default.nix
> @@ -9,16 +9,16 @@ in
> [...]
> +    sha256 = "sha256-QvU1Y3syr6PZbTRebbZF4sEzI4lIj1enJe2F/gGfvQM=";
>    };
>  
> -  cargoSha256 = "sha256-IfseODaoqlPNBlVjS+9+rKXAOq29TgULMA/ogmqg0NA=";
> +  cargoSha256 = "sha256-lylRGg5pzJ4sBS3bY4ObMoJ5s5kakMLTtq1VOnmS5HM=";
>  
>    postPatch = ''
>      # Upstream specifies 1.57; nixpkgs has 1.56 which also produces a working

Nixpkgs has a more recent version of Rust now.
