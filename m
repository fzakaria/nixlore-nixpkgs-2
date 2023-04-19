From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.datetime: init at 5.1
Date: Wed, 19 Apr 2023 03:45:53 +0000
Message-ID: <215393.rc1170776216@nixpkgs.nixlore.dev>
In-Reply-To: <215393.patch.e076d0af227c@nixpkgs.nixlore.dev>
References: <215393@nixpkgs.nixlore.dev> <215393.patch.e076d0af227c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215393#discussion_r1170776216
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datetime/default.nix b/pkgs/development/python-modules/datetime/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "5.0";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "zopefoundation";
> +    repo = pname;

```suggestion
    repo = "datetime";
```
Since repo and pname are not semantically the same, it is better not to reuse variables.
