From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{muscima, mung, omrdatasettools}: init
Date: Fri, 23 Apr 2021 22:44:43 +0000
Message-ID: <120472.rc619529563@nixpkgs.nixlore.dev>
In-Reply-To: <120472.patch.ed68fa60fba4@nixpkgs.nixlore.dev>
References: <120472@nixpkgs.nixlore.dev> <120472.patch.ed68fa60fba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120472#discussion_r619529563
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mung/default.nix b/pkgs/development/python-modules/mung/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  checkInputs = [
> +    pytest
> +  ];
> +
> +  checkPhase = ''
> +    pytest test/
> +  '';

```suggestion
  checkInputs = [
    pytestCheckHook
  ];
```
