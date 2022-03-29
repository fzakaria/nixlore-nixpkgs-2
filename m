From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: 8.10 -> 8.20, unstable-2021-05-05 -> 2022-03-14, cleanup, add myself as maintainer
Date: Tue, 29 Mar 2022 10:39:44 +0000
Message-ID: <165846.rc837325128@nixpkgs.nixlore.dev>
In-Reply-To: <165846.patch.687834f44d67@nixpkgs.nixlore.dev>
References: <165846@nixpkgs.nixlore.dev> <165846.patch.687834f44d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165846#discussion_r837325128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -841,6 +841,8 @@ mapAliases ({
>    openbazaar-client = throw "openbazzar-client has been removed from nixpkgs as upstream has abandoned the project"; # Added 2022-01-06
>    opencascade_oce = throw "'opencascade_oce' has been renamed to/replaced by 'opencascade'"; # Converted to throw 2022-02-22
>    opencl-icd = throw "'opencl-icd' has been renamed to/replaced by 'ocl-icd'"; # Converted to throw 2022-02-22
> +  openconnect_head = throw "openconnect_head has been renamed to openconnect_unstable"; # Converted to throw 2022-03-27
> +  openconnect_gnutls = throw "the 'openconnect_gnutls' alias for 'openconnect' has been removed, use 'openconnect' instead"; # Converted to throw 2022-03-27

```suggestion
  openconnect_head = openconnect_unstable; # Added 2022-03-27
  openconnect_gnutls = openconnect; # Added 2022-03-27
```
