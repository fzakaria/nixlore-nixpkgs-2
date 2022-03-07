From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add ofek
Date: Mon, 07 Mar 2022 04:05:23 +0000
Message-ID: <163088.rc820365901@nixpkgs.nixlore.dev>
In-Reply-To: <163088.r901215508@nixpkgs.nixlore.dev>
References: <163088@nixpkgs.nixlore.dev> <163088.r901215508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163088#discussion_r820365901
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, intreehooks
> +, pythonOlder
> +, isPy27
> +
> +# All runtime dependencies
> +, editables ? null

```suggestion
, editables
```
`? null` should not be used in nixpkgs
