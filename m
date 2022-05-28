From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegisub: 3.2.2 -> 3.3.2
Date: Sat, 28 May 2022 21:52:36 +0000
Message-ID: <175080.rc884182309@nixpkgs.nixlore.dev>
In-Reply-To: <175080.rc884182228@nixpkgs.nixlore.dev>
References: <175080@nixpkgs.nixlore.dev> <175080.rc884182228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175080#discussion_r884182309
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -37,64 +39,39 @@
> [...]
> +  patches = [ ./no-git.patch ];
>  
>    nativeBuildInputs = [
> +    autoreconfHook
>      intltool
> +    luajit52
>      pkg-config
> +    which # required, because otherwise, "make: *** No rule to make target '/build/source/lua', needed by '/build/source/src/libresrc/bitmap.h'."

Also, remember to break long lines at the 80-char limit. Even in the github online it looks huge.
