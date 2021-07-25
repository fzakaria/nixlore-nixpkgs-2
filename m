From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsmixer: init at 0.5.5
Date: Sun, 25 Jul 2021 23:13:34 +0000
Message-ID: <131520.rc676215739@nixpkgs.nixlore.dev>
In-Reply-To: <131520.patch.650514a5ca45@nixpkgs.nixlore.dev>
References: <131520@nixpkgs.nixlore.dev> <131520.patch.650514a5ca45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131520#discussion_r676215739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rsmixer/default.nix b/pkgs/applications/audio/rsmixer/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "jantap";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "HvmX3GCMExkQ74OGiYsDlsNfJk+i258A5seNy3e+wCw=";
> +  };
> +
> +  cargoLock.lockFile = "${src}/Cargo.lock";
> +

```suggestion
```
this should be the default
