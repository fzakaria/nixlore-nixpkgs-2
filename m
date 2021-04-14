From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corosync: 2.4.5 -> 3.1.2; kronosnet: init at 1.20
Date: Wed, 14 Apr 2021 21:06:47 +0000
Message-ID: <119460.rc613587266@nixpkgs.nixlore.dev>
In-Reply-To: <119460.patch.2c8dc8104a95@nixpkgs.nixlore.dev>
References: <119460@nixpkgs.nixlore.dev> <119460.patch.2c8dc8104a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119460#discussion_r613587266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kronosnet/default.nix b/pkgs/development/libraries/kronosnet/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-lP5W+4b9McU2Uqibh2SucIu2y4KluO3B1RpAJKgYq/M=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig doxygen ];

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config doxygen ];
```
