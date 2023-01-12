From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: 0.2.0 -> 0.2.1
Date: Thu, 12 Jan 2023 17:16:19 +0000
Message-ID: <209772.rc1068390591@nixpkgs.nixlore.dev>
In-Reply-To: <209772.rc1068378324@nixpkgs.nixlore.dev>
References: <209772@nixpkgs.nixlore.dev> <209772.rc1068378324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209772#discussion_r1068390591
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
> @@ -20,13 +20,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "riverwm";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-BrOZch6wkiBB4rk0M7Aoy8sZh8uOTQFOPxd3xLyy/K0=";
> +    rev = "refs/tags/v${version}";
> +    # sha256 = "sha256-BrOZch6wkiBB4rk0M7Aoy8sZh8uOTQFOPxd3xLyy/K0=";

Clearly committed by accident. Thanks, I've removed it.
