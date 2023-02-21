From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.voluptuous-serialize: 2.5.0 -> 2.6.0
Date: Tue, 21 Feb 2023 10:52:15 +0000
Message-ID: <216861.rc1112892006@nixpkgs.nixlore.dev>
In-Reply-To: <216861.patch.74563ad7428d@nixpkgs.nixlore.dev>
References: <216861@nixpkgs.nixlore.dev> <216861.patch.74563ad7428d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216861#discussion_r1112892006
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/voluptuous-serialize/default.nix b/pkgs/development/python-modules/voluptuous-serialize/default.nix
> @@ -1,37 +1,43 @@
> [...]
> -  propagatedBuildInputs = [ voluptuous ];
> +  propagatedBuildInputs = [
> +    voluptuous
> +  ];
>  
>    nativeCheckInputs = [
>      pytestCheckHook
>      voluptuous

```suggestion
```

It's already being propagated.
