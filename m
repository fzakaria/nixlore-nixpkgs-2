From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Postgrest Service
Date: Fri, 16 Sep 2022 09:24:08 +0000
Message-ID: <191201.rc972827718@nixpkgs.nixlore.dev>
In-Reply-To: <191201@nixpkgs.nixlore.dev>
References: <191201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191201#discussion_r972827718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -221,7 +221,21 @@ self: super: {
> [...]
> +      pkgs.postgresql
> +      pkgs.postgresqlTestHook
> +    ];
> +  }) (doJailbreak (dontCheck (super.postgrest.overrideAttrs (old: { src =
> +    pkgs.fetchFromGitHub {
> +      owner = "postgrest";
> +      repo = "postgrest";
> +      rev = "a41380b96595499e976f160c03d11a8bfec6a303";

```suggestion
      rev = "v10.0.0";
```
