From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Fri, 10 Sep 2021 08:18:08 +0000
Message-ID: <137133.rc705990136@nixpkgs.nixlore.dev>
In-Reply-To: <137133.rc705735921@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.rc705735921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r705990136
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linux-router/default.nix b/pkgs/tools/networking/linux-router/default.nix
> @@ -0,0 +1,89 @@
> +# SOURCE: https://github.com/NixOS/nixpkgs/pull/92787/files
> +
> +{ stdenv, lib, fetchFromGitHub, makeWrapper
> +
> +# Dependencies

Your sorting of the packages looks good now. Maybe you could get rid of some blank lines to make it more compact. The comments Dependencies and General dependencies are not necessary IMHO.

Beyond the grouping of features and packages there is no clear guideline of how the inputs should be sorted. A common pattern is that `iib`, `stdenv` etc. are named first and very often you will find packages group that will go into `nativeBuildInputs` and `buildInputs` respectively.
