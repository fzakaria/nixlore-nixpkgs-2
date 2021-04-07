From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiodiscover: init at 1.3.2
Date: Wed, 07 Apr 2021 22:45:07 +0000
Message-ID: <118176.rc609117296@nixpkgs.nixlore.dev>
In-Reply-To: <118176.patch.4a238865363c@nixpkgs.nixlore.dev>
References: <118176@nixpkgs.nixlore.dev> <118176.patch.4a238865363c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118176#discussion_r609117296
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async-dns/default.nix b/pkgs/development/python-modules/async-dns/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  disabled = pythonOlder "3.6";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "gera2ld";
> +    repo = "async_dns";
> +    rev = "v${version}";
> +    sha256 = "0hrpjgbssvr95z9jdnmx853r6h6mih0w138hz301ll94mi8zpbsg";

```
hash mismatch in fixed-output derivation '/nix/store/5pw32azgcikiv6gfrs4swzz5xhhcyqyd-source':
  wanted: sha256:0hrpjgbssvr95z9jdnmx853r6h6mih0w138hz301ll94mi8zpbsg
  got:    sha256:1z8j0s3dwcyavarhx41q75k1cmfzmwiqdh4svv3v15np26cywyag
```

I'm fixing this up myself.
