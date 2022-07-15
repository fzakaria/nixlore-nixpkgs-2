From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xapian: 1.4.19 -> 1.4.20
Date: Fri, 15 Jul 2022 14:27:03 +0000
Message-ID: <181467.rc922220789@nixpkgs.nixlore.dev>
In-Reply-To: <181467.patch.e1c0a925e065@nixpkgs.nixlore.dev>
References: <181467@nixpkgs.nixlore.dev> <181467.patch.e1c0a925e065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181467#discussion_r922220789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xapian/default.nix b/pkgs/development/libraries/xapian/default.nix
> @@ -38,5 +38,8 @@ let
>      };
>    };
>  in {
> -  xapian_1_4 = generic "1.4.19" "sha256-H8pI/KbMNSbMS6k90ZT+nBMmhXt47c+zfmjQhtcUqcM=";
> +  # Don't forget to change the hashes in xapian-omega and
> +  # python3Packages.xapian. They inherit the version from this package, and
> +  # should always be built with the equivalent xapian version.

👍🏼
