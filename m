From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 21.2.3 -> 21.2.4
Date: Mon, 01 Nov 2021 17:05:42 +0000
Message-ID: <144139.rc740378813@nixpkgs.nixlore.dev>
In-Reply-To: <144139.rc740369891@nixpkgs.nixlore.dev>
References: <144139@nixpkgs.nixlore.dev> <144139.rc740369891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144139#discussion_r740378813
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
> @@ -18,13 +18,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "dbeaver";
> -  version = "21.2.3"; # When updating also update fetchedMavenDeps.sha256
> +  version = "21.2.4"; # When updating also update fetchedMavenDeps.sha256

`fetchedMavenDeps.sha256` did not change, just like e.g. in [21.1.5 -> 21.2.0](https://github.com/NixOS/nixpkgs/commit/526d290b7ce8391eafb693af09281ebaa09bf00b) and [21.0.1 -> 21.0.2](https://github.com/NixOS/nixpkgs/commit/835a9598eea863bfd7cf5fd31e7d0b932c23c0bb). 

I'm always setting `fakeSha256` before building.
