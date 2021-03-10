From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages.multinomials: 1.5.2 -> 1.5.4
Date: Wed, 10 Mar 2021 13:55:22 +0000
Message-ID: <115427.rc591532764@nixpkgs.nixlore.dev>
In-Reply-To: <115427.patch.97be2fe4e5fe@nixpkgs.nixlore.dev>
References: <115427@nixpkgs.nixlore.dev> <115427.patch.97be2fe4e5fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115427#discussion_r591532764
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/multinomials/default.nix b/pkgs/development/coq-modules/multinomials/default.nix
> @@ -32,3 +38,4 @@ with lib; mkCoqDerivation {
>      license = licenses.cecill-c;
>    };
>  }
> +// optionalAttrs (args?useDune) { inherit usedDune; }

```suggestion
// optionalAttrs (args?useDune2) { inherit usedDune2; }
```
That's a bug though!
