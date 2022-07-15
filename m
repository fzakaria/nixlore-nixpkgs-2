From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python310Packages.dm-haiku: 0.0.6 -> 0.0.7
Date: Fri, 15 Jul 2022 19:45:11 +0000
Message-ID: <181326.rc922471860@nixpkgs.nixlore.dev>
In-Reply-To: <181326.patch.83f818b892bf@nixpkgs.nixlore.dev>
References: <181326@nixpkgs.nixlore.dev> <181326.patch.83f818b892bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181326#discussion_r922471860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trfl/default.nix b/pkgs/development/python-modules/trfl/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    tensorflow-probability
> +  ];
> +
> +  checkInputs = [
> +    nose
> +    pytestCheckHook
> +    tensorflow
> +    tensorflow-probability

```suggestion
```
duplicates from propagatedBuildInputs
