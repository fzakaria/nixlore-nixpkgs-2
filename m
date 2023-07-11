From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.geonames: init at 0.3.0
Date: Tue, 11 Jul 2023 08:53:17 +0000
Message-ID: <241259.rc1259426942@nixpkgs.nixlore.dev>
In-Reply-To: <241259.patch.b2f4cdf2fedf@nixpkgs.nixlore.dev>
References: <241259@nixpkgs.nixlore.dev> <241259.patch.b2f4cdf2fedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241259#discussion_r1259426942
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/geonames/default.nix b/pkgs/desktops/lomiri/development/geonames/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +    rev = finalAttrs.version;
> +    hash = "sha256-Mo7Khj2pgdJ9kT3npFXnh1WTSsY/B1egWTccbAXFNY8=";
> +  };
> +
> +  outputs = [
> +    "out"
> +    "dev"
> +    "bin"

```
lib.optionals withExamples [
    "bin"
]
```
