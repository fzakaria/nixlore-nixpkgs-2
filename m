From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] home-assistant dependencies
Date: Tue, 02 Feb 2021 21:13:12 +0000
Message-ID: <111661.rc568934774@nixpkgs.nixlore.dev>
In-Reply-To: <111661.patch.7938f40c354d@nixpkgs.nixlore.dev>
References: <111661@nixpkgs.nixlore.dev> <111661.patch.7938f40c354d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111661#discussion_r568934774
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -144,7 +144,9 @@ let
>  
>                postPatch = let
>                  ignoreVersionConstraints = [
> +                  "emoji"
>                    "sentry-sdk"
> +                  "watchdog"

That's indeed very neat to avoid build failures.
