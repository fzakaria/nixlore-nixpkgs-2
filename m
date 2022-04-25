From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ranger: add optional python dependencies
Date: Mon, 25 Apr 2022 23:22:59 +0000
Message-ID: <170328.rc858098178@nixpkgs.nixlore.dev>
In-Reply-To: <170328.patch.bf778936f360@nixpkgs.nixlore.dev>
References: <170328@nixpkgs.nixlore.dev> <170328.patch.bf778936f360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170328#discussion_r858098178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
> @@ -1,5 +1,8 @@
> -{ lib, fetchFromGitHub, python3Packages, file, less, highlight
> -, imagePreviewSupport ? true, w3m }:
> +{ lib, fetchFromGitHub, python3Packages, file, less, highlight, w3m
> +, imagePreviewSupport ? true
> +, neoVimSupport ? true
> +, improvedEncodingDetection ? true
> +, rightToLeftTextSupport ? false}:

```suggestion
, rightToLeftTextSupport ? false
}:
```
