From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starfetch: init at 0.0.2
Date: Tue, 19 Apr 2022 12:56:11 +0000
Message-ID: <167541.rc853031717@nixpkgs.nixlore.dev>
In-Reply-To: <167541.patch.e008bf75ab66@nixpkgs.nixlore.dev>
References: <167541@nixpkgs.nixlore.dev> <167541.patch.e008bf75ab66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167541#discussion_r853031717
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starfetch/default.nix b/pkgs/tools/misc/starfetch/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mkdir -p $out/share
> +    cp starfetch $out/bin/
> +    cp -r res/* $out/share/

This shouldn't just go in `$out/share`, it should go in `$out/share/starfetch`
