From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] wine: 7.x -> 8.x
Date: Thu, 26 Jan 2023 22:56:48 +0000
Message-ID: <212645.rc1088423144@nixpkgs.nixlore.dev>
In-Reply-To: <212645.rc1088414232@nixpkgs.nixlore.dev>
References: <212645@nixpkgs.nixlore.dev> <212645.rc1088414232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212645#discussion_r1088423144
X-GitHub-Login: SFrijters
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

I didn't run the update script because of the major version bump; I assumed I had to manually update this variant as well.
How does the script work in this case? It just pulls HEAD, right? How do we know which commit from the range that has `8.0` in the version file to pick? Is it just always updated with the wayland patches on top? I don't use this wine variant at all myself so I normally don't touch it but because of the removal of options I felt I needed to this time.
From the current state the update script moves to rev to 2f80bd757739f2dd8da41abceae6b87d2c568152, is that correct?
