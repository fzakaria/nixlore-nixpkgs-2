From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asuka: init at 0.8.0
Date: Thu, 25 Jun 2020 06:21:50 +0000
Message-ID: <91453.rc445331270@nixpkgs.nixlore.dev>
In-Reply-To: <91453.patch.93574e51613d@nixpkgs.nixlore.dev>
References: <91453@nixpkgs.nixlore.dev> <91453.patch.93574e51613d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91453#discussion_r445331270
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/asuka/default.nix b/pkgs/applications/networking/browsers/asuka/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    url = "https://git.sr.ht/~julienxx/${pname}/archive/${version}.tar.gz";
> +    sha256 = "10hmsdwf2nrsmpycqa08vd31c6vhx7w5fhvv5a9f92sqp0lcavf0";
> +  };
> +
> +  cargoPatches = [ ./cargo-lock.patch ];
> +
> +  cargoSha256 = "0csj63x77nkdh543pzl9cbaip6xp8anw0942hc6j19y7yicd29ns";
> +  verifyCargoDeps = true;

```suggestion
```

`verifyCargoDeps` is no longer used by `buildRustPackage`.
