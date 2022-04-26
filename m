From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init/nutils
Date: Tue, 26 Apr 2022 13:34:57 +0000
Message-ID: <169716.rc858721732@nixpkgs.nixlore.dev>
In-Reply-To: <169716.patch.fae5f5aa902f@nixpkgs.nixlore.dev>
References: <169716@nixpkgs.nixlore.dev> <169716.patch.fae5f5aa902f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169716#discussion_r858721732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nutils/default.nix b/pkgs/development/python-modules/nutils/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [
> +    numpy
> +    treelog
> +    stringly
> +  ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} -m unittest discover -b -t . -s tests

```
ImportError: Start directory is not importable: 'tests'
```
