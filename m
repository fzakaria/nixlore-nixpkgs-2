From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfwbar: init at 1.0_beta11
Date: Tue, 16 May 2023 05:36:34 +0000
Message-ID: <232069.rc1194627278@nixpkgs.nixlore.dev>
In-Reply-To: <232069.rc1194478777@nixpkgs.nixlore.dev>
References: <232069@nixpkgs.nixlore.dev> <232069.rc1194478777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232069#discussion_r1194627278
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sfwbar/default.nix b/pkgs/applications/misc/sfwbar/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, libpulseaudio
> +, libmpdclient
> +, libxkbcommon
> +,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "sfwbar";
> +  version = "1.0_beta11";

Yes, there are no proper stable releases worth using - I believe the maintainer treats beta releases akin to actual releases.
