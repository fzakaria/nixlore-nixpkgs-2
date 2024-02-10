From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fls: init at 2022-10-25
Date: Sat, 10 Feb 2024 10:40:05 +0000
Message-ID: <222870.rc1485052155@nixpkgs.nixlore.dev>
In-Reply-To: <222870.patch.718cf38165a8@nixpkgs.nixlore.dev>
References: <222870@nixpkgs.nixlore.dev> <222870.patch.718cf38165a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222870#discussion_r1485052155
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fls/default.nix b/pkgs/tools/misc/fls/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "sha256-+dO439SZyo4mEogwVqmoMB702neKwFGxHz5yAlfouGQ=";
> +  };
> +
> +  # Cargo.lock is outdated
> +  cargoPatches = [ ./update-cargo-lock.diff ];
> +
> +  cargoSha256 = "sha256-MfcrmolPKka9MHCCCvvzRZXC2vl0/XYUz5Bq0C9J5p0=";

```suggestion
  cargoHash = "sha256-MfcrmolPKka9MHCCCvvzRZXC2vl0/XYUz5Bq0C9J5p0=";
```
