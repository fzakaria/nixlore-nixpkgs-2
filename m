From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: refactor derivation
Date: Sat, 14 Oct 2023 10:34:55 +0000
Message-ID: <259479.rc1359316966@nixpkgs.nixlore.dev>
In-Reply-To: <259479.rc1357042575@nixpkgs.nixlore.dev>
References: <259479@nixpkgs.nixlore.dev> <259479.rc1357042575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259479#discussion_r1359316966
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtickit/default.nix b/pkgs/development/libraries/libtickit/default.nix
> @@ -1,54 +1,67 @@
> [...]
>        programs. It provides a full set of output drawing functions, and handles keyboard and mouse
>        input events.
>      '';
>      homepage = "https://www.leonerd.org.uk/code/libtickit/";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ onemoresuza ];
> -    platforms = platforms.unix;
> +    license = lib.licenses.mit;

Went back to the `with lib;` statement.
