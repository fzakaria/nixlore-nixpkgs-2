From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprine-bin: init at 2.55.2
Date: Sat, 01 Jan 2022 14:09:00 +0000
Message-ID: <108400.rc777111973@nixpkgs.nixlore.dev>
In-Reply-To: <108400.patch.00c7a8ee424c@nixpkgs.nixlore.dev>
References: <108400@nixpkgs.nixlore.dev> <108400.patch.00c7a8ee424c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108400#discussion_r777111973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-dmg.nix b/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-dmg.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  sourceRoot = nameApp;
> +
> +  nativeBuildInputs = [ undmg ];
> +
> +  installPhase = ''
> +    mkdir -p $out/Applications/${nameApp}
> +    cp -R . $out/Applications/${nameApp}

```suggestion
    mkdir -p $out/Applications/Caprine.app
    cp -R . $out/Applications/Caprine.app
```
