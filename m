From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Mon, 04 Jan 2021 23:59:36 +0000
Message-ID: <105877.rc551639978@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc550751319@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc550751319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r551639978
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/meta-fetch/default.nix b/pkgs/build-support/coq/meta-fetch/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +            url = "https://api.${domain}/repos/${owner}/${repo}/tarball/pull/${head pr}/head";
> +          } // optionalAttrs (args?sha256) { inherit sha256; });
> +        }] # default
> +        (fetchTarball {
> +          url = "https://${domain}/${owner}/${repo}/archive/${rev}.tar.gz";
> +            inherit name;
> +        });
> +        gitlab-fetch = fetchTarball ({

I tried and had some trouble.
I will try again now the rest works.
