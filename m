From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iconnconfig: init at 0.5.2-beta
Date: Sat, 28 Nov 2020 20:41:52 +0000
Message-ID: <99598.rc532104409@nixpkgs.nixlore.dev>
In-Reply-To: <99598.patch.553cf9640681@nixpkgs.nixlore.dev>
References: <99598@nixpkgs.nixlore.dev> <99598.patch.553cf9640681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99598#discussion_r532104409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/iconnconfig/default.nix b/pkgs/applications/audio/iconnconfig/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    sha256 = "1n6lkqy9ihqffs1s2ihdzzhk7dxi1cjj4igs3m00m8h0b5g78gga";
> +  };
> +
> +  sourceRoot = "source/iconnconfig";
> +
> +  unpackPhase = ''
> +    mkdir -p ${sourceRoot}
> +    mkdir -p source/PKControls

```suggestion
    mkdir -p ${sourceRoot} source/PKControls
```
