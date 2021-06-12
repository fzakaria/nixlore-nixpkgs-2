From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iotop-c: add new package
Date: Sat, 12 Jun 2021 20:01:03 +0000
Message-ID: <126697.rc650430648@nixpkgs.nixlore.dev>
In-Reply-To: <126697.patch.34ee46760f1c@nixpkgs.nixlore.dev>
References: <126697@nixpkgs.nixlore.dev> <126697.patch.34ee46760f1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126697#discussion_r650430648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iotop-c/default.nix b/pkgs/os-specific/linux/iotop-c/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Tomas-M";
> +    repo = "iotop";
> +    rev = version;
> +    sha256 = "0hjy30155c3nijx3jgyn5kpj293632p0j6f3lf5acdfax1ynav86";
> +  };
> +
> +  buildInputs = [ ncurses pkg-config ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ ncurses ];
```
