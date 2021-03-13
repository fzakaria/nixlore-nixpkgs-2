From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sat, 13 Mar 2021 11:44:20 +0000
Message-ID: <98734.rc593740897@nixpkgs.nixlore.dev>
In-Reply-To: <98734.rc588857378@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.rc588857378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r593740897
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/zerobin/default.nix b/pkgs/applications/networking/zerobin/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  # zerobin has no check, but checking would fail with:
> +  # nix_run_setup runserver: Received extra arguments: test
> +  # See https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495823510
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A client side encrypted pastebin";

I'm adding myself as maintainer in becase I might help others updating/fixing `zerobin`'s packaging in the future, but I'm not using it, so I won't be updating it by my own.
