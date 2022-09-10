From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phosh: 0.17 -> 0.21
Date: Sat, 10 Sep 2022 05:01:30 +0000
Message-ID: <183907.rc967593560@nixpkgs.nixlore.dev>
In-Reply-To: <183907.rc962345446@nixpkgs.nixlore.dev>
References: <183907@nixpkgs.nixlore.dev> <183907.rc962345446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183907#discussion_r967593560
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
> @@ -21,44 +21,42 @@
> [...]
> -      # xwayland: Allow to retrieve _NET_STARTUP_ID
> +      # xdg-activation: Deduplicate token creation code
>        (fetchpatch {
> -        name = "allow-to-retrieve-net-startup-id.patch";
> -        url = "https://github.com/swaywm/wlroots/commit/66593071bc90a1cccaeedc636eb6f33c973f5362.patch";
> -        sha256 = "sha256-yKf/twdUzrII5IakH7AH6LGyPDo9Nl/gIB0pTThSTfY=";
> +        name = "xdg-activation-deduplicate-token-creation-code.patch";
> +        url = "https://gitlab.freedesktop.org/wlroots/wlroots/-/commit/dd03d839ab56.patch";

Done.
