From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plyer: init at 2.0.0
Date: Thu, 09 Sep 2021 07:50:05 +0000
Message-ID: <136902.rc705077411@nixpkgs.nixlore.dev>
In-Reply-To: <136902.patch.cbb73d41dfd5@nixpkgs.nixlore.dev>
References: <136902@nixpkgs.nixlore.dev> <136902.patch.cbb73d41dfd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136902#discussion_r705077411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyer/default.nix b/pkgs/development/python-modules/plyer/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kivy";
> +    repo = "plyer";
> +    rev = version;
> +    sha256 = "15z1wpq6s69s76r6akzgg340bpc21l2r1j8270gp7i1rpnffcjwm";
> +  };
> +
> +  propagatedBuildInputs = [ python3Packages.keyring ];

```suggestion
  propagatedBuildInputs = [ keyring ];
```
