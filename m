From: "yamashitax" <yamashitax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitx-bin: init at 0.23
Date: Sat, 02 Mar 2024 23:37:50 +0000
Message-ID: <225130.rc1510104837@nixpkgs.nixlore.dev>
In-Reply-To: <225130.rc1325857272@nixpkgs.nixlore.dev>
References: <225130@nixpkgs.nixlore.dev> <225130.rc1325857272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225130#discussion_r1510104837
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/gitx-bin/default.nix b/pkgs/os-specific/darwin/gitx-bin/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "The best fork of the best lightweight, visual git client for macOS.";
> +    homepage = "https://gitx.github.io";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ yamashitax ];
> +    platforms = platforms.darwin;

@toonn 

> The former keeps Hydra from spending time on building and caching a binary.

This applies to only binary files, and - as you indicated - is something that should be avoided whenever we are not building from source, I assume?

> The latter is useful for those who want insights into where software comes from.

Interesting, thank you for the tip.
