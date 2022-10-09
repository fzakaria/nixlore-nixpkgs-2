From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Sun, 09 Oct 2022 22:11:13 +0000
Message-ID: <177272.rc990847264@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc990846656@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc990846656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r990847264
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -113,6 +108,42 @@ let
>    showLicense = showLicenseOrSourceType;
>    showSourceType = showLicenseOrSourceType;
>  
> +  # Extract a list of warnigns from the derivation. Every warning has a `kind` and `message` field.

```suggestion
  # Extract a list of warnings from the derivation. Every warning has a `kind` and `message` field.
```
