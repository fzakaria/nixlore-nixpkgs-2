From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri-url-dispatcher: init at 0.1.3
Date: Sat, 16 Dec 2023 16:12:44 +0000
Message-ID: <259377.rc1428850882@nixpkgs.nixlore.dev>
In-Reply-To: <259377.patch.128551827c02@nixpkgs.nixlore.dev>
References: <259377@nixpkgs.nixlore.dev> <259377.patch.128551827c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259377#discussion_r1428850882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +    cmake
> +    glib # for gdbus-codegen
> +    intltool
> +    makeWrapper
> +    pkg-config
> +    (python3.withPackages (ps: with ps; [
> +      setuptools
> +    ] ++ lib.optionals finalAttrs.doCheck [

```suggestion
    ] ++ lib.optionals finalAttrs.finalPackage.doCheck [
```
