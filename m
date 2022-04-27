From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uthenticode: 1.0.4 -> 1.0.8; pe-parse: 1.2.0 -> 2.0.0
Date: Wed, 27 Apr 2022 15:42:12 +0000
Message-ID: <170544.rc859956071@nixpkgs.nixlore.dev>
In-Reply-To: <170544.patch.2ad049162539@nixpkgs.nixlore.dev>
References: <170544@nixpkgs.nixlore.dev> <170544.patch.2ad049162539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170544#discussion_r859956071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/uthenticode/default.nix b/pkgs/development/libraries/uthenticode/default.nix
> @@ -2,27 +2,20 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "16j91cki63zk4d7wzwvq8al98l8hmvcdil3vfp44ink4q4bfswkx";
> +    hash = "sha256-H4fAHZM+vYaUkXZE4f7r2bxw9dno7O+lYrqQ9/6YPWA=";
>    };
>  
> -  patches = [
> -    # adds USE_SYSTEM_GTEST cmake flag, the patch won't be necessary in next versions
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
