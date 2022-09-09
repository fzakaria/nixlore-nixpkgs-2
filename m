From: "jcs090218" <jcs090218@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacsPackages.yes-no: init at 2017-10-01
Date: Fri, 09 Sep 2022 05:01:20 +0000
Message-ID: <190159.rc966627921@nixpkgs.nixlore.dev>
In-Reply-To: <190159.rc966614405@nixpkgs.nixlore.dev>
References: <190159@nixpkgs.nixlore.dev> <190159.rc966614405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190159#discussion_r966627921
X-GitHub-Login: jcs090218
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/yes-no/default.nix b/pkgs/applications/editors/emacs/elisp-packages/yes-no/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, fetchurl, trivialBuild }:
> +
> +trivialBuild {
> +  pname = "yes-no";
> +  version = "0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/emacsmirror/emacswiki.org/blob/185fdc34fb1e02b43759ad933d3ee5646b0e78f8/yes-no.el";

Updated! Thanks!
