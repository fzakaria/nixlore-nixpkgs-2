From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] threema-desktop: 1.2.31 -> 1.2.36
Date: Tue, 19 Sep 2023 09:11:34 +0000
Message-ID: <255899.rc1329818063@nixpkgs.nixlore.dev>
In-Reply-To: <255899.patch.0c26b3cb92bf@nixpkgs.nixlore.dev>
References: <255899@nixpkgs.nixlore.dev> <255899.patch.0c26b3cb92bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255899#discussion_r1329818063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix b/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix
> @@ -34,6 +50,8 @@ stdenv.mkDerivation rec {
>      # This will cause confusion, not needed
>      rm -r usr/bin
>      mv usr $out
> +    # https://github.com/NixOS/nixpkgs/issues/254798, this is not used

```suggestion
    # https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1722604390, this is not used
```
