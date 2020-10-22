From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lens: init at 3.6.7
Date: Thu, 22 Oct 2020 07:06:40 +0000
Message-ID: <101325.rc509926330@nixpkgs.nixlore.dev>
In-Reply-To: <101325.patch.e833e5be2f7a@nixpkgs.nixlore.dev>
References: <101325@nixpkgs.nixlore.dev> <101325.patch.e833e5be2f7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101325#discussion_r509926330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/lens/default.nix b/pkgs/applications/networking/cluster/lens/default.nix
> @@ -0,0 +1,44 @@
> +{ lib
> +, fetchurl
> +, appimageTools
> +}:

```suggestion
{ lib, fetchurl, appimageTools }:
```
