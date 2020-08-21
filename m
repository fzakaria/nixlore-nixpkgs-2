From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Fri, 21 Aug 2020 07:13:17 +0000
Message-ID: <95098.rc474456413@nixpkgs.nixlore.dev>
In-Reply-To: <95098.rc474253710@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.rc474253710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r474456413
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-subtitles/default.nix b/pkgs/applications/video/gnome-subtitles/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +, libxml2
> +}:
> +let
> +  version = "1.6";
> +in
> +stdenv.mkDerivation {
> +  pname = "gnome-subtitles";
> +  inherit version;

Thanks for suggestion. Applied
