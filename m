From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib3mf: 2.0.0 -> 2.1.1
Date: Sat, 20 Mar 2021 15:45:37 +0000
Message-ID: <116952.rc598126447@nixpkgs.nixlore.dev>
In-Reply-To: <116952.rc598005568@nixpkgs.nixlore.dev>
References: <116952@nixpkgs.nixlore.dev> <116952.rc598005568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116952#discussion_r598126447
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lib3mf/default.nix b/pkgs/development/libraries/lib3mf/default.nix
> @@ -1,26 +1,26 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "3MFConsortium";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "0w4d9zvl95g1x3r5nyd6cr27g6fwhhwaivh8a5r1xs5l6if21x19";
> +    sha256 = "0qah4dgird4z1l4lhcfijr5fwnclhfxk5br7fwmqcwkws82y8nia";
> +    fetchSubmodules = true;

Fortunately upstream has added cmake flags to use the system dependencies now, so this was easy.
