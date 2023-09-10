From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] migra: init at 3.0.1647431138
Date: Sun, 10 Sep 2023 22:27:27 +0000
Message-ID: <253004.rc1320874535@nixpkgs.nixlore.dev>
In-Reply-To: <253004.patch.6f66321bf79e@nixpkgs.nixlore.dev>
References: <253004@nixpkgs.nixlore.dev> <253004.patch.6f66321bf79e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253004#discussion_r1320874535
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schemainspect/default.nix b/pkgs/development/python-modules/schemainspect/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-opWtVvehnAnl4e+fFtrb9jkuJhlstfBbWv5hPJnOdGg=";
> +  };
> +
> +  nativeCheckInputs = [
> +    # pytestCheckHook
> +    # pytest-cov

In general we don't test codestyle or coverage in nixpkgs. We care for correctness in behaviour and logic, not development metrics.

```suggestion
```
