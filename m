From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siril: 0.99.8.1 -> 0.99.10.1
Date: Sat, 26 Jun 2021 17:06:59 +0000
Message-ID: <128159.rc659193252@nixpkgs.nixlore.dev>
In-Reply-To: <128159.patch.193e721cb2dc@nixpkgs.nixlore.dev>
References: <128159@nixpkgs.nixlore.dev> <128159.patch.193e721cb2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128159#discussion_r659193252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/siril/default.nix b/pkgs/applications/science/astronomy/siril/default.nix
> @@ -47,7 +39,8 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.siril.org/";
>      description = "Astrophotographic image processing tool";
>      license = licenses.gpl3Plus;
> +    changelog = "https://gitlab.com/free-astro/siril/-/blob/${version}/ChangeLog";

```suggestion
    changelog = "https://gitlab.com/free-astro/siril/-/blob/HEAD/ChangeLog";
```
