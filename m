From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmw: 0.46 -> 0.47
Date: Mon, 08 Nov 2021 18:36:54 +0000
Message-ID: <144798.rc744993616@nixpkgs.nixlore.dev>
In-Reply-To: <144798.patch.5641c103cd11@nixpkgs.nixlore.dev>
References: <144798@nixpkgs.nixlore.dev> <144798.patch.5641c103cd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144798#discussion_r744993616
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/recastnavigation/default.nix b/pkgs/development/libraries/recastnavigation/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  # use latest revision for the CMake build process and OpenMW
> +  # OpenMW use e75adf86f91eb3082220085e42dda62679f9a3ea
> +  version = "2021-03-05";
> +
> +  src = fetchFromGitHub {
> +    owner = "recastnavigation";
> +    repo = "recastnavigation";
> +    rev = "c5cbd53024c8a9d8d097a4371215e3342d2fdc87";

Checks: https://github.com/recastnavigation/recastnavigation/commit/c5cbd53024c8a9d8d097a4371215e3342d2fdc87
