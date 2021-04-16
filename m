From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add couple python dependencies
Date: Fri, 16 Apr 2021 22:47:55 +0000
Message-ID: <119573.rc615156658@nixpkgs.nixlore.dev>
In-Reply-To: <119573.patch.fb46c46761c7@nixpkgs.nixlore.dev>
References: <119573@nixpkgs.nixlore.dev> <119573.patch.fb46c46761c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119573#discussion_r615156658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymdstat/default.nix b/pkgs/development/python-modules/pymdstat/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "nicolargo";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "01hj8vyd9f7610sqvzphpr033rvnazbwvl11gi18ia3yqlnlncp0";
> +  };
> +
> +  checkPhase = ''
> +    python $src/unitest.py

```suggestion
    ${python.interpreter} $src/unitest.py
```
