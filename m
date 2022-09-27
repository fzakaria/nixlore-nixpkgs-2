From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] generic-updater: more flexible with name, pname, version and attr path, and cleanups
Date: Tue, 27 Sep 2022 22:31:26 +0000
Message-ID: <193248.rc981781590@nixpkgs.nixlore.dev>
In-Reply-To: <193248.patch.f15117a8740a@nixpkgs.nixlore.dev>
References: <193248@nixpkgs.nixlore.dev> <193248.patch.f15117a8740a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193248#discussion_r981781590
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/generic-updater.nix b/pkgs/common-updater/generic-updater.nix
> @@ -15,22 +16,28 @@ let
> [...]
> -    version="$2"
> -    attr_path="$3"
> -    version_lister="$4"
> -    ignored_versions="$5"
> -    rev_prefix="$6"
> -    odd_unstable="$7"
> -    patchlevel_unstable="$8"
> +    name="$1"

At this point it might be nice to use actual named arguments like `update-source-version` does. But we can leave that for another time.
