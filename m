From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.fairseq: init at 0.12.3
Date: Tue, 11 Jul 2023 00:38:23 +0000
Message-ID: <242398.rc1259036984@nixpkgs.nixlore.dev>
In-Reply-To: <242398.patch.5da0087d8162@nixpkgs.nixlore.dev>
References: <242398@nixpkgs.nixlore.dev> <242398.patch.5da0087d8162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242398#discussion_r1259036984
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fairseq/default.nix b/pkgs/development/python-modules/fairseq/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  inherit version pname;
> +
> +  # Pypi source package doesn't contain tests
> +  src = fetchFromGitHub {
> +    owner = "pytorch";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "";

```suggestion
    hash = "sha256-XX/grU5ljQCwx33miGoFc/7Uj9fZDtmhm4Fz7L4U+Bc=";
```
