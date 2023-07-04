From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xontrib-*: init at various
Date: Tue, 04 Jul 2023 13:36:39 +0000
Message-ID: <241386.rc1252041863@nixpkgs.nixlore.dev>
In-Reply-To: <241386.r1512906155@nixpkgs.nixlore.dev>
References: <241386@nixpkgs.nixlore.dev> <241386.r1512906155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241386#discussion_r1252041863
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xontrib-abbrevs/default.nix b/pkgs/development/python-modules/xontrib-abbrevs/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  name = "xontrib-abbrevs";
> +  version = "0.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "xonsh";
> +    repo = name;
> +    rev = version;
> +    sha256 = "sha256-DrZRIU5mzu8RUzm0jak/Eo12wbvWYusJpmqgIAVwe00=";

```suggestion
    hash = "sha256-DrZRIU5mzu8RUzm0jak/Eo12wbvWYusJpmqgIAVwe00=";
```

We use `hash`, as the SRI hash already encodes the hash type.
