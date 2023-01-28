From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hledger-utils: init at 1.12.1 (also init so far unpackaged dependencies)
Date: Sat, 28 Jan 2023 22:40:59 +0000
Message-ID: <212407.rc1089826784@nixpkgs.nixlore.dev>
In-Reply-To: <212407.patch.332a06e011fe@nixpkgs.nixlore.dev>
References: <212407@nixpkgs.nixlore.dev> <212407.patch.332a06e011fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212407#discussion_r1089826784
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drawille/default.nix b/pkgs/development/python-modules/drawille/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-t4nS8TWbEGKHibIbLfZZycPQxTiEzuJ7DYsa6Twi+8s=";
> +  };
> +
> +  doCheck = false;

```suggestion
  doCheck = false; # pypi package has no tests, git has no tags
```

A short explanation can go a long way.
