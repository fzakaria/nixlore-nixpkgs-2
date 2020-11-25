From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lexicon: 3.4.3 -> 3.4.4
Date: Wed, 25 Nov 2020 22:28:31 +0000
Message-ID: <102223.rc530674253@nixpkgs.nixlore.dev>
In-Reply-To: <102223.patch.f4af933f9382@nixpkgs.nixlore.dev>
References: <102223@nixpkgs.nixlore.dev> <102223.patch.f4af933f9382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102223#discussion_r530674253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lexicon/default.nix b/pkgs/tools/admin/lexicon/default.nix
> @@ -1,44 +1,20 @@
> [...]
> -      localzone = super.localzone.overridePythonAttrs(oldAttrs: rec {
> -        meta = oldAttrs.meta // { broken = false; };
> -      });
> -    };
> -  };
> -in
> -  with py.pkgs;
> +with python3Packages;

Please don't use with in the entire file.
