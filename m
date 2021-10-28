From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-unstable: 2021-08-11 -> 2021-10-27
Date: Thu, 28 Oct 2021 17:39:44 +0000
Message-ID: <143216.rc738614446@nixpkgs.nixlore.dev>
In-Reply-To: <143216.rc737852531@nixpkgs.nixlore.dev>
References: <143216@nixpkgs.nixlore.dev> <143216.rc737852531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143216#discussion_r738614446
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra/common.nix b/pkgs/development/tools/misc/hydra/common.nix
> @@ -131,6 +134,9 @@ in stdenv.mkDerivation rec {
>  
>    dontStrip = true;
>  
> +  # Disable tests since they fail.
> +  doCheck = false;

Up for grabs. I couldn't get them to work, and since they're disabled by default I justed wanted to make it explicit here.

Some extra dependencies are required (some are not packaged), and I got some failures I wasn't sure about what to do about.
