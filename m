From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imapsync: 1.727 -> 2.200
Date: Mon, 26 Sep 2022 07:12:12 +0000
Message-ID: <190558.rc979634027@nixpkgs.nixlore.dev>
In-Reply-To: <190558.rc979462961@nixpkgs.nixlore.dev>
References: <190558@nixpkgs.nixlore.dev> <190558.rc979462961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190558#discussion_r979634027
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/imapsync/default.nix b/pkgs/tools/networking/imapsync/default.nix
> @@ -1,12 +1,20 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "imapsync";
> +    repo = "imapsync";
> +    rev = "imapsync-${version}";
> +    sha256 = "sha256-EM8nT9v6ZHpEG33/ibPqvfgFoAF36nhq6Y+RUWK4vR0=";
>    };
>  
>    patchPhase = ''

Fixed, thanks.
