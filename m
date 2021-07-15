From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oath-toolkit: fix darwin build by disabling pam
Date: Thu, 15 Jul 2021 21:55:14 +0000
Message-ID: <130301.rc670830728@nixpkgs.nixlore.dev>
In-Reply-To: <130301.patch.8f92483bf6c7@nixpkgs.nixlore.dev>
References: <130301@nixpkgs.nixlore.dev> <130301.patch.8f92483bf6c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130301#discussion_r670830728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/oath-toolkit/default.nix b/pkgs/tools/security/oath-toolkit/default.nix
> @@ -1,6 +1,7 @@
>  { lib, stdenv, fetchurl, pam, xmlsec }:
>  
>  let
> +  #TODO Switch to OpenPAM once https://gitlab.com/oath-toolkit/oath-toolkit/-/issues/26 is addressed upstream

```suggestion
  # TODO: Switch to OpenPAM once https://gitlab.com/oath-toolkit/oath-toolkit/-/issues/26 is addressed upstream
```
