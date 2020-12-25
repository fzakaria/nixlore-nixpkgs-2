From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: 4.19 -> 5.10
Date: Fri, 25 Dec 2020 21:52:58 +0000
Message-ID: <107597.rc548915033@nixpkgs.nixlore.dev>
In-Reply-To: <107597.rc548914747@nixpkgs.nixlore.dev>
References: <107597@nixpkgs.nixlore.dev> <107597.rc548914747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107597#discussion_r548915033
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libinih/default.nix b/pkgs/development/libraries/libinih/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "";

As explained above, I didn't remove them, I just did not add them.
