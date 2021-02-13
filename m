From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zsjed: init at 0.3
Date: Sat, 13 Feb 2021 02:22:28 +0000
Message-ID: <112959.rc575606097@nixpkgs.nixlore.dev>
In-Reply-To: <112959.patch.5c7ce3a67979@nixpkgs.nixlore.dev>
References: <112959@nixpkgs.nixlore.dev> <112959.patch.5c7ce3a67979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112959#discussion_r575606097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zsjed/default.nix b/pkgs/tools/misc/zsjed/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    url = "https://ytrizja.de/distfiles/zsjed-${version}.tar.gz";
> +    sha256 = "1rcrvrqjsv80ldz7cscqbrf98jb0yd2in97irrzlpask699z5k29";
> +  };
> +
> +  nativeBuildInputs = [
> +    coreutils # mkdir, install
> +    gnused
> +  ];

```suggestion
```
Should be included in stdenv.
