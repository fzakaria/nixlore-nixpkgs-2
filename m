From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veikk-linux-driver-gui: init at 2.0
Date: Sat, 05 Jun 2021 22:56:13 +0000
Message-ID: <125859.rc646045644@nixpkgs.nixlore.dev>
In-Reply-To: <125859.r676813375@nixpkgs.nixlore.dev>
References: <125859@nixpkgs.nixlore.dev> <125859.r676813375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125859#discussion_r646045644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/veikk/gui/default.nix b/pkgs/os-specific/linux/veikk/gui/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jlam55555";
> +    repo = name;
> +    rev = version;
> +    sha256 = "02g1q79kwjlzg95w38a1d7nxvcry8xcsvhax2js4c7xqvzhkki5j";
> +  };
> +
> +  nativeBuildInputs = [ qmake gnumake ];

```suggestion
  nativeBuildInputs = [ qmake ];
```
already part of stdenv.
