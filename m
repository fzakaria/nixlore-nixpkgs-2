From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: Add DefaultSearchProviderEnabled option
Date: Sun, 16 Jan 2022 17:01:07 +0000
Message-ID: <155139.rc785469393@nixpkgs.nixlore.dev>
In-Reply-To: <155139.patch.32c8a5de6668@nixpkgs.nixlore.dev>
References: <155139@nixpkgs.nixlore.dev> <155139.patch.32c8a5de6668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155139#discussion_r785469393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -50,6 +51,13 @@ in
>          example = "https://nixos.org";
>        };
>  
> +      defaultSearchProviderEnabled = mkOption {
> +        type = types.bool;

```suggestion
        type = types.nullOr types.bool;
```
