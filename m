From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lexicon: 3.4.3 -> 3.4.4
Date: Sat, 28 Nov 2020 20:19:20 +0000
Message-ID: <102223.rc532102195@nixpkgs.nixlore.dev>
In-Reply-To: <102223.rc530674253@nixpkgs.nixlore.dev>
References: <102223@nixpkgs.nixlore.dev> <102223.rc530674253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102223#discussion_r532102195
X-GitHub-Login: flyfloh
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

Fixed
