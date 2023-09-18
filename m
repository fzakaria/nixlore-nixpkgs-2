From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kotsu: init at 0.3.3
Date: Mon, 18 Sep 2023 11:01:26 +0000
Message-ID: <255695.rc1328557626@nixpkgs.nixlore.dev>
In-Reply-To: <255695.patch.f6b76f03c7ca@nixpkgs.nixlore.dev>
References: <255695@nixpkgs.nixlore.dev> <255695.patch.f6b76f03c7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255695#discussion_r1328557626
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kotsu/default.nix b/pkgs/development/python-modules/kotsu/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ pandas typing-extensions ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-mock
> +    pytest-cov

```suggestion
```
We do not need to measure coverage, because we run tests to verify that the package works appropriately.
