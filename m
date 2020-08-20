From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Thu, 20 Aug 2020 20:28:00 +0000
Message-ID: <95098.rc474253710@nixpkgs.nixlore.dev>
In-Reply-To: <95098.patch.6d693982a76d@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.patch.6d693982a76d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r474253710
X-GitHub-Login: jonringer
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

personal preference, don't feel strongly about it
```suggestion
stdenv.mkDerivation rec {
  pname = "gnome-subtitles";
  version = "1.6";
```
