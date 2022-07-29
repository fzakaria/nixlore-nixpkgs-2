From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciftilib: init at 1.6.0
Date: Fri, 29 Jul 2022 05:50:34 +0000
Message-ID: <183005.rc932889704@nixpkgs.nixlore.dev>
In-Reply-To: <183005.patch.a821f7c91a6b@nixpkgs.nixlore.dev>
References: <183005@nixpkgs.nixlore.dev> <183005.patch.a821f7c91a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183005#discussion_r932889704
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/ciftilib/default.nix b/pkgs/development/libraries/science/biology/ciftilib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "ciftilib";
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Washington-University";
> +    repo = "CiftiLib";
> +    rev = "v${version}";
> +    sha256 = "xc2dpMse4SozYEV/w3rXCrh1LKpTThq5nHB2y5uAD0A=";

This hash format is barely used in derivations, better use the full SRI format.

```suggestion
    hash = "sha256-xc2dpMse4SozYEV/w3rXCrh1LKpTThq5nHB2y5uAD0A=";
```
