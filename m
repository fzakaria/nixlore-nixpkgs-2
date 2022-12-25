From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25-tools: init at 0.0.10-rc5
Date: Sun, 25 Dec 2022 17:31:17 +0000
Message-ID: <207585.rc1056980443@nixpkgs.nixlore.dev>
In-Reply-To: <207585.rc1056919734@nixpkgs.nixlore.dev>
References: <207585@nixpkgs.nixlore.dev> <207585.rc1056919734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207585#discussion_r1056980443
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/ax25-tools/default.nix b/pkgs/applications/radio/ax25-tools/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "ax25-tools";
> +  version = "0.0.10-rc5";
> +
> +  buildInputs = [ libax25 ];
> +
> +  # Due to recent unsolvable administrative domain problems with linux-ax25.org,

Id like to keep this for any of the packages that were effected by this move from `linux-ax25.org` to `linux-ax25.in-berlin.de` for the next ~6 months

Reason being is theres still many references to the old URL out in the community and it was hard down for several months during 2022 with no clear communication to those in the amateur radio community to the outage. I hope this note helps others understand this is the new primary source of truth.

https://linux-ax25.in-berlin.de/wiki/Main_Page is where I got the verbiage
