From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages.cryptography: include missing patch file
Date: Fri, 04 Feb 2022 01:39:35 +0000
Message-ID: <157733.rc799103748@nixpkgs.nixlore.dev>
In-Reply-To: <157733.patch.587c5c84213b@nixpkgs.nixlore.dev>
References: <157733@nixpkgs.nixlore.dev> <157733.patch.587c5c84213b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157733#discussion_r799103748
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python2-modules/pytest-forked/default.nix b/pkgs/development/python2-modules/pytest-forked/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = "Run tests in isolated forked subprocesses";
> +    homepage = "https://github.com/pytest-dev/pytest-forked";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ dotlambda ];

```suggestion
    maintainers = with lib.maintainers; [ aanderse ];
```
