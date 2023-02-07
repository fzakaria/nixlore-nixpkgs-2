From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nng: 1.5.2 -> 1.6.0-prerelease and to rPackages.nanonext dependencies
Date: Tue, 07 Feb 2023 00:50:02 +0000
Message-ID: <212537.rc1098064593@nixpkgs.nixlore.dev>
In-Reply-To: <212537.rc1097975046@nixpkgs.nixlore.dev>
References: <212537@nixpkgs.nixlore.dev> <212537.rc1097975046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212537#discussion_r1098064593
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nng/default.nix b/pkgs/development/libraries/nng/default.nix
> @@ -2,13 +2,14 @@
> [...]
> +  version = "1.6.0-prerelease";
>  
>    src = fetchFromGitHub {
>      owner = "nanomsg";
>      repo = "nng";
> -    rev = "v${version}";
> -    sha256 = "sha256-qbjMLpPk5FxH710Mf8AIraY0mERbaxVVhTT94W0EV+k=";
> +    #rev = "v${version}";

Thanks and done!
