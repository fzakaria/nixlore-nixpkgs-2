From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xournalpp: 1.1.3 -> 1.2.0
Date: Mon, 31 Jul 2023 07:58:15 +0000
Message-ID: <246281.rc1278921198@nixpkgs.nixlore.dev>
In-Reply-To: <246281.patch.8aa5c814085b@nixpkgs.nixlore.dev>
References: <246281@nixpkgs.nixlore.dev> <246281.patch.8aa5c814085b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246281#discussion_r1278921198
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/xournalpp/default.nix b/pkgs/applications/graphics/xournalpp/default.nix
> @@ -23,18 +24,20 @@
> [...]
> +    sha256 = "sha256-0xsNfnKdGl34qeN0KZbII9w6PzC1HvvO7mtlNlRvUqQ=";
>    };
>  
>    nativeBuildInputs = [ cmake gettext pkg-config wrapGAppsHook ];
>    buildInputs =
> -    [ glib
> +    [
> +      alsaLib

```suggestion
      alsa-lib
```
