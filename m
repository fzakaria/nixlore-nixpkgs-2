From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fprintd-tod: fix build
Date: Fri, 08 Jul 2022 15:00:01 +0000
Message-ID: <180253.rc916901506@nixpkgs.nixlore.dev>
In-Reply-To: <180253.patch.f4710680afea@nixpkgs.nixlore.dev>
References: <180253@nixpkgs.nixlore.dev> <180253.patch.f4710680afea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180253#discussion_r916901506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/tod.nix b/pkgs/tools/security/fprintd/tod.nix
> @@ -18,4 +19,29 @@
>        rev = "v${version}";
>        sha256 = "sha256-rOTVThHOY/Q2IIu2RGiv26UE2V/JFfWWnfKZQfKl5Mg=";
>      };
> +
> +    patches = patches ++ [

```suggestion
    patches = oldAttrs.patches ++ [
```
