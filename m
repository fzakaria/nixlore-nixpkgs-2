From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: init at 2023.01.21
Date: Fri, 07 Apr 2023 17:01:36 +0000
Message-ID: <225054.rc1160835798@nixpkgs.nixlore.dev>
In-Reply-To: <225054.patch.3fdb0346d778@nixpkgs.nixlore.dev>
References: <225054@nixpkgs.nixlore.dev> <225054.patch.3fdb0346d778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225054#discussion_r1160835798
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    outputHashMode = "recursive";
> +    outputHashAlgo = "sha256";
> +    outputHash = "sha256-7R6nadWFv7A5Hv14D9egsTD/zcKK5uK9LQlHmwtbKdE=";
> +  };
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = "phpactor";
> +  version = "2023.01.21";

```suggestion
  inherit version;
```
