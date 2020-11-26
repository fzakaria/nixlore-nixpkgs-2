From: "wayofthepie" <wayofthepie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert beam docs to commonmark (see #104962)
Date: Thu, 26 Nov 2020 12:39:18 +0000
Message-ID: <105007.rc531001639@nixpkgs.nixlore.dev>
In-Reply-To: <105007.rc530916783@nixpkgs.nixlore.dev>
References: <105007@nixpkgs.nixlore.dev> <105007.rc530916783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105007#discussion_r531001639
X-GitHub-Login: wayofthepie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -0,0 +1,116 @@
> [...]
> +## How to Install BEAM Packages
> +
> +BEAM builders are not registered at the top level, simply because they
> +are not relevant to the vast majority of Nix users. To install any of
> +those builders into your profile, refer to them by their attribute path
> +`beamPackages.rebar3`:
> +
> +    $ nix-env -f "<nixpkgs>" -iA beamPackages.rebar3

Ah I didn't notice this. The old way with docbook was definitely better in terms of usability. Will keep as is anyway, unless folks in general want to keep the `screen` tags for stuff like this.
