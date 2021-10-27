From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp_4: init at 4.0.1
Date: Wed, 27 Oct 2021 19:33:53 +0000
Message-ID: <137707.rc737784288@nixpkgs.nixlore.dev>
In-Reply-To: <137707.patch.ae883b464e7c@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev> <137707.patch.ae883b464e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707#discussion_r737784288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/4.nix b/pkgs/development/libraries/arrow-cpp/4.nix
> @@ -0,0 +1,32 @@
> [...]
> +    url =
> +      "https://github.com/jemalloc/jemalloc/releases/download/5.2.1/jemalloc-5.2.1.tar.bz2";
> +    hash = "sha256-NDMOXOJ2CZ4uiVDZM121qHVomkxqVnUe87HYxTf4h/Y=";
> +  };
> +
> +  arrow-mimalloc = fetchurl {
> +    url =
> +      "https://github.com/microsoft/mimalloc/archive/v1.6.4.tar.gz";

```suggestion
    url = "https://github.com/microsoft/mimalloc/archive/v1.6.4.tar.gz";
```
