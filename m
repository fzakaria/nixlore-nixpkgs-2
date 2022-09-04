From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arch-install-scripts: 24 -> 26
Date: Sun, 04 Sep 2022 10:46:06 +0000
Message-ID: <189678.rc962291567@nixpkgs.nixlore.dev>
In-Reply-To: <189678.patch.66fdc40068ac@nixpkgs.nixlore.dev>
References: <189678@nixpkgs.nixlore.dev> <189678.patch.66fdc40068ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189678#discussion_r962291567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/arch-install-scripts/default.nix b/pkgs/tools/misc/arch-install-scripts/default.nix
> @@ -5,30 +5,42 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "06rydiliis34lbz5fsayhbczs1xqi1a80jnhxafpjf6k3rfji6iq";
> +    hash = "sha256-TRo1ANKSt3njw4HdBMUymMJDpTkL/i5/hdSqxHZnuYw=";
>    };
>  
>    nativeBuildInputs = [ asciidoc gnum4 ];
>  
>    preBuild = ''

```suggestion
  postPatch = ''
```
