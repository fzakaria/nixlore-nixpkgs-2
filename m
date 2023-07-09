From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 15:15:32 +0000
Message-ID: <224881.rc1257499997@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257499997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pihole-adminlte/default.nix b/pkgs/servers/pihole-adminlte/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share
> +    cp -r -t $out/share *.php img/ scripts/ style/
> +
> +    mkdir -p $out/share/doc/$name/
> +    cp README.md $out/share/doc/$name/

```suggestion
    mkdir -p $out/share/doc/pihole-adminlte/
    cp README.md $out/share/doc/pihole-adminlte/
```
normally we don't install those but whatever
