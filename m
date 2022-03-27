From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] srsran: init at 21.10
Date: Sun, 27 Mar 2022 10:14:18 +0000
Message-ID: <164167.rc835883810@nixpkgs.nixlore.dev>
In-Reply-To: <164167.patch.0fdf618fdb37@nixpkgs.nixlore.dev>
References: <164167@nixpkgs.nixlore.dev> <164167.patch.0fdf618fdb37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164167#discussion_r835883810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/srsran/default.nix b/pkgs/applications/radio/srsran/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "srsran";
> +    repo = "srsran";
> +    rev = "release_${builtins.replaceStrings ["."] ["_"] version}";
> +    sha256 = "sha256-uJv8khevp7g2p4zT6bkrut67kvMu+fuL1VHDDit0viw=";
> +  };
> +
> +  nativeBuildInputs = [cmake pkg-config];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
