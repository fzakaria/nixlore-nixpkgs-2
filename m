From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] wine: 7.x -> 8.x
Date: Thu, 26 Jan 2023 22:42:53 +0000
Message-ID: <212645.rc1088414232@nixpkgs.nixlore.dev>
In-Reply-To: <212645.patch.ee03c8669f91@nixpkgs.nixlore.dev>
References: <212645@nixpkgs.nixlore.dev> <212645.patch.ee03c8669f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212645#discussion_r1088414232
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
> @@ -115,12 +115,12 @@ in rec {
> [...]
> -    sha256 = "sha256-UrukAnlfrr6eeVwFSEOWSVSfyMHbMT1o1tfXxow61xY=";
> +    version = "8.0";
> +    hash = "sha256-xjk3Eq1aatF+0rDK09cEbIQAhSWCm67Sz5JXlIESuUs=";
>      domain = "gitlab.collabora.com";
>      owner = "alf";
>      repo = "wine";
> -    rev = "1dc9821ef0b6109c74d0c95cd5418caf7f9feaf1";
> +    rev = "6677c044abb711f423fadfb61f2c9a37da6ff686";

I don't think this commit contains the Wayland driver; it looks like this is just the upstream 8.0 release commit, without the Wayland patches. Did the update script supply this or did you set it manually?
