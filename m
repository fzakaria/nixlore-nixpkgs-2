From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.bottle: 0.12.19 -> 0.12.21
Date: Wed, 22 Jun 2022 12:40:31 +0000
Message-ID: <178506.rc903691736@nixpkgs.nixlore.dev>
In-Reply-To: <178506.patch.a4afd6aa1e01@nixpkgs.nixlore.dev>
References: <178506@nixpkgs.nixlore.dev> <178506.patch.a4afd6aa1e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178506#discussion_r903691736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bottle/default.nix b/pkgs/development/python-modules/bottle/default.nix
> @@ -1,21 +1,38 @@
> [...]
> +  disabledTests = [
> +    "test_delete_cookie"
> +    "test_error"
> +    "test_error_in_generator_callback"
> +  ];
>  
>    meta = with lib; {
>      homepage = "http://bottlepy.org";

```suggestion
    homepage = "https://bottlepy.org";
```
or better link https://github.com/bottlepy/bottle/ . I couldn't find a source link on their doc website.
