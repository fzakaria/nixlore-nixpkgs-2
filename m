From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages.multinomials: 1.5.2 -> 1.5.4
Date: Wed, 10 Mar 2021 14:00:03 +0000
Message-ID: <115427.rc591537845@nixpkgs.nixlore.dev>
In-Reply-To: <115427.rc591532764@nixpkgs.nixlore.dev>
References: <115427@nixpkgs.nixlore.dev> <115427.rc591532764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115427#discussion_r591537845
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/multinomials/default.nix b/pkgs/development/coq-modules/multinomials/default.nix
> @@ -32,3 +38,4 @@ with lib; mkCoqDerivation {
>      license = licenses.cecill-c;
>    };
>  }
> +// optionalAttrs (args?useDune) { inherit usedDune; }

Is it? Shouldn’t this be the same as the parameter name at the beginning of the file?

Also, there seems to be one extra `d`…
