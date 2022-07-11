From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sgrep: init at 1.94a
Date: Mon, 11 Jul 2022 05:43:27 +0000
Message-ID: <180874.rc917559161@nixpkgs.nixlore.dev>
In-Reply-To: <180874.patch.37681056c20e@nixpkgs.nixlore.dev>
References: <180874@nixpkgs.nixlore.dev> <180874.patch.37681056c20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180874#discussion_r917559161
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgrep/default.nix b/pkgs/tools/text/sgrep/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +    src = fetchurl {
> +      url =
> +        "https://www.cs.helsinki.fi/pub/Software/Local/Sgrep/sgrep-${version}.tar.gz";
> +      sha256 = "sha256-1bFkeOOrRHNeJCg9LYldLJyAE5yVIo3zvbKsRGOV+vk=";
> +    };
> +
> +    buildInputs = [ makeWrapper ];

```suggestion
    nativeBuildInputs = [ makeWrapper ];
```

`makeWrapper` should be in `nativeBuildInputs`
