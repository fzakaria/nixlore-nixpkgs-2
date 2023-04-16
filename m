From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy-views: init at 0.3.2
Date: Sun, 16 Apr 2023 12:53:49 +0000
Message-ID: <226257.rc1167907363@nixpkgs.nixlore.dev>
In-Reply-To: <226257.patch.dc15146cbec9@nixpkgs.nixlore.dev>
References: <226257@nixpkgs.nixlore.dev> <226257.patch.dc15146cbec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226257#discussion_r1167907363
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-views/default.nix b/pkgs/development/python-modules/sqlalchemy-views/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "sqlalchemy-views";
> +  version = "0.3.2";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    repo = pname;
> +    owner = "jklukas";
> +    rev = "5f959ed4a898068fd6073a452c5a13f4e19ea59e";

Use the tag instead.

```suggestion
    rev = "refs/tags/v${version}";
```
