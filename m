From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sdrangel: 6.18.1 -> 6.20.3
Date: Sat, 16 Jul 2022 20:57:59 +0000
Message-ID: <169078.rc922720735@nixpkgs.nixlore.dev>
In-Reply-To: <169078.patch.eacaa7676c01@nixpkgs.nixlore.dev>
References: <169078@nixpkgs.nixlore.dev> <169078.patch.eacaa7676c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078#discussion_r922720735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sgp4/default.nix b/pkgs/development/libraries/sgp4/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dnwrnr";
> +    repo = "sgp4";
> +    rev = "ca9d4d97af4ee62461de6f13e0c85d1dc6000040";
> +    sha256 = "sha256-56It/71R10U+Hnhw2tC16e5fZdyfQ8DLx6LVq65Rjvc=";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkg-config ];

```suggestion
  nativeBuildInputs = [ cmake ];
```
There are no libraries to find.
