From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashup-events: init at it's-complicated
Date: Mon, 11 Jan 2021 23:22:51 +0000
Message-ID: <107182.rc555402673@nixpkgs.nixlore.dev>
In-Reply-To: <107182.rc555376685@nixpkgs.nixlore.dev>
References: <107182@nixpkgs.nixlore.dev> <107182.rc555376685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107182#discussion_r555402673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bashup-events/generic.nix b/pkgs/development/libraries/bashup-events/generic.nix
> @@ -0,0 +1,90 @@
> [...]
> +resholvePackage rec {
> +  # bashup.events doesn't version yet but it has two variants with
> +  # differing features/performance characteristics:
> +  # - branch master: a variant for bash 3.2+
> +  # - branch bash44: a variant for bash 4.4+
> +  pname = "bashup-events${variant}";
> +  # should be unstable-YYYY-MM-DD
> +  inherit version;

Then why do we have so many packages which gave unstable in the version?
