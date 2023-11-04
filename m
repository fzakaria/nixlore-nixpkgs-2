From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktop-postflop: init at 0.2.7
Date: Sat, 04 Nov 2023 11:57:50 +0000
Message-ID: <252951.rc1382379692@nixpkgs.nixlore.dev>
In-Reply-To: <252951.patch.de488190ae36@nixpkgs.nixlore.dev>
References: <252951@nixpkgs.nixlore.dev> <252951.patch.de488190ae36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252951#discussion_r1382379692
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desktop-postflop/package.nix b/pkgs/by-name/de/desktop-postflop/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      cp -r dist/* $out
> +    '';
> +  };
> +
> +  description = "A free, open-source GTO solver for Texas hold'em poker";

```suggestion
  description = "Free, open-source GTO solver for Texas hold'em poker";
```
