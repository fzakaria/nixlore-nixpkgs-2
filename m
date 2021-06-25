From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imagej: 150 -> 153
Date: Fri, 25 Jun 2021 10:26:33 +0000
Message-ID: <128077.rc658662344@nixpkgs.nixlore.dev>
In-Reply-To: <128077.patch.796ae067c4b6@nixpkgs.nixlore.dev>
References: <128077@nixpkgs.nixlore.dev> <128077.patch.796ae067c4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128077#discussion_r658662344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imagej/default.nix b/pkgs/applications/graphics/imagej/default.nix
> @@ -1,48 +1,65 @@
> [...]
> -        It runs on any computer with a Java 1.4 or later virtual machine.
> -      '';
> -      license = licenses.publicDomain;
> -      platforms = with platforms; linux ++ darwin;
> -      maintainers = with maintainers; [ yuriaisaka ];
> -    };
> +    license = licenses.publicDomain;
> +    platforms = with platforms; linux ++ darwin;

```suggestion
    platforms = platforms.unix;
```
