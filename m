From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valent: init at unstable-2023-03-02
Date: Fri, 03 Mar 2023 21:14:35 +0000
Message-ID: <218401.rc1125016253@nixpkgs.nixlore.dev>
In-Reply-To: <218401.patch.9acd60aa46f2@nixpkgs.nixlore.dev>
References: <218401@nixpkgs.nixlore.dev> <218401.patch.9acd60aa46f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218401#discussion_r1125016253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/valent/default.nix b/pkgs/applications/misc/valent/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  pname = "valent";
> +  version = "unstable-2023-02-27";
> +
> +  src = fetchFromGitHub {
> +    owner = "andyholmes";
> +    repo = "valent";
> +    rev = "e35147fd334b9dc5e3ae71f5943fd94286611a4a";
> +    fetchSubmodules = true;

Why not package https://gitlab.gnome.org/GNOME/libgnome-volume-control ?
