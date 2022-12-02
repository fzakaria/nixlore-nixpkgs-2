From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] headscale: 0.16.4 -> 0.17.0
Date: Fri, 02 Dec 2022 23:04:51 +0000
Message-ID: <204191.rc1038614772@nixpkgs.nixlore.dev>
In-Reply-To: <204191.patch.e16dc92fc565@nixpkgs.nixlore.dev>
References: <204191@nixpkgs.nixlore.dev> <204191.patch.e16dc92fc565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204191#discussion_r1038614772
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -369,10 +387,14 @@ in
>        db_type = mkDefault cfg.database.type;
>        db_path = mkDefault cfg.database.path;
>  
> -      log_level = mkDefault cfg.logLevel;
> -
> +      log {

```suggestion
      log = {
```
