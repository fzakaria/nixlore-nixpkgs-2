From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitimage: 0.18.3 -> 0.19.3 + broken packages
Date: Thu, 18 Aug 2022 17:43:45 +0000
Message-ID: <181972.rc949427610@nixpkgs.nixlore.dev>
In-Reply-To: <181972.r1077759509@nixpkgs.nixlore.dev>
References: <181972@nixpkgs.nixlore.dev> <181972.r1077759509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181972#discussion_r949427610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-image/0_18.nix b/pkgs/development/python-modules/scikit-image/0_18.nix
> @@ -0,0 +1,8 @@
> +# Legacy 0.18.3 version, needed for some old packages
> +# See https://github.com/scikit-image/scikit-image/releases/tag/v0.19.0
> +# and https://github.com/scikit-image/scikit-image/issues/6093
> +
> +(import ./common.nix) {

I'd rather use overwrites because we want to get rid of this asap. Also is this package never used in propagatedBuildInputs?
