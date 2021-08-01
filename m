From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: 0.47.04 -> 0.47.05
Date: Sun, 01 Aug 2021 00:13:41 +0000
Message-ID: <114710.rc680426075@nixpkgs.nixlore.dev>
In-Reply-To: <114710.patch.696344ad8196@nixpkgs.nixlore.dev>
References: <114710@nixpkgs.nixlore.dev> <114710.patch.696344ad8196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114710#discussion_r680426075
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/twbt/default.nix b/pkgs/games/dwarf-fortress/twbt/default.nix
> @@ -50,6 +50,12 @@ let
>        sha256 = "092dgp8fh1j4nqr9wbzn89ib1nhscclr8m91lfxsvg0mgn7j8xlv";
>        prerelease = true;
>      };
> +    "0.47.05" = {
> +      twbtRelease = "6.xx";
> +      dfhackRelease = "0.47.05-beta1";

This seems to cause problems because it doesn't match "0.47.05-r1" above.
