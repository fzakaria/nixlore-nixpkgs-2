From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Mon, 01 Nov 2021 04:37:52 +0000
Message-ID: <142825.rc739952055@nixpkgs.nixlore.dev>
In-Reply-To: <142825.rc739224867@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.rc739224867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r739952055
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dhall/build-dhall-url.nix b/pkgs/development/interpreters/dhall/build-dhall-url.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +   data = ".local/share";
> +
> +   cacheDhall = "${cache}/dhall";
> +
> +   dataDhall = "${data}/dhall";
> +
> +   sourceFile = "source.dhall";

As far as I know, we don't have an enforced coding style for Nixpkgs.  Until we do, I don't think it makes sense to take the time to change things like this.

I think it is more important that all the Dhall-related files have a similar style.

Although I'd like to leave the final decision about this to @Gabriel439.
