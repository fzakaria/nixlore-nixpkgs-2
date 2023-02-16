From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuckr: init at 0.7.0
Date: Thu, 16 Feb 2023 14:02:51 +0000
Message-ID: <216544.rc1108517459@nixpkgs.nixlore.dev>
In-Reply-To: <216544.patch.6657a4d538a0@nixpkgs.nixlore.dev>
References: <216544@nixpkgs.nixlore.dev> <216544.patch.6657a4d538a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216544#discussion_r1108517459
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuckr/default.nix b/pkgs/applications/misc/tuckr/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "RaphGL";
> +    repo = "Tuckr";
> +    rev = version;
> +    sha256 = "sha256-mpI0iAGMIzGGdObH5bfyA3iioNdquzLDZoSWxbAOsJ0=";
> +  };
> +
> +  cargoPatches = [ ./update-cargo-lock.diff ]; # Cargo.lock is not up-to-date

```suggestion
  cargoPatches = [ ./update-cargo-lock.diff ];
```

Redundancy.
