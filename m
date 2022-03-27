From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Sun, 27 Mar 2022 14:30:47 +0000
Message-ID: <165871.rc835916054@nixpkgs.nixlore.dev>
In-Reply-To: <165871.r922459217@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev> <165871.r922459217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#discussion_r835916054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ion-python/default.nix b/pkgs/development/python-modules/ion-python/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    pname = "amazon.ion";
> +    inherit version;
> +    sha256 = "sha256-vtztUHSnGoPYozhwvigxEdieVtbKNfV4B5yZ4MHaWGw=";
> +  };
> +
> +  propagatedBuildInputs = [ jsonconversion six ];
> +
> +  checkInputs = [ pytest-runner pytest ];

```suggestion
  checkInputs = [ pytestCheckHook ];
```
