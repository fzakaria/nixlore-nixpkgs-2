From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smart-wallpaper: init at unstable-2022-09-01
Date: Thu, 01 Sep 2022 22:20:28 +0000
Message-ID: <189301.rc961147190@nixpkgs.nixlore.dev>
In-Reply-To: <189301.patch.e3887562bc1b@nixpkgs.nixlore.dev>
References: <189301@nixpkgs.nixlore.dev> <189301.patch.e3887562bc1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189301#discussion_r961147190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/smart-wallpaper/default.nix b/pkgs/tools/X11/smart-wallpaper/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "sha256-cFgvuntdKPzdQJ7xE2DIT+aNAazocIhM6BBbcQOlryU=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -Dm755 -t $out/bin smart-wallpaper

```suggestion
    install -Dm755 -t $out/bin smart-wallpaper
```
-D already does that
