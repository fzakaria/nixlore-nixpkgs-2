From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rsinstrument: init at 1.53.1
Date: Thu, 08 Jun 2023 06:44:22 +0000
Message-ID: <236290.rc1222528214@nixpkgs.nixlore.dev>
In-Reply-To: <236290.patch.12f0bb51db96@nixpkgs.nixlore.dev>
References: <236290@nixpkgs.nixlore.dev> <236290.patch.12f0bb51db96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236290#discussion_r1222528214
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsinstrument/default.nix b/pkgs/development/python-modules/rsinstrument/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  format = "setuptools";
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    pname = "RsInstrument";
> +    inherit version;
> +    sha256 = "sha256-QlbaQUlh1U8GhgP9bGKqQdTyzF0gb+dOMWws8Uqji+8=";

```suggestion
    hash = "sha256-QlbaQUlh1U8GhgP9bGKqQdTyzF0gb+dOMWws8Uqji+8=";
```
