From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uthenticode: init at 1.0.4
Date: Thu, 14 Jan 2021 17:20:42 +0000
Message-ID: <109378.rc557562311@nixpkgs.nixlore.dev>
In-Reply-To: <109378.rc557541917@nixpkgs.nixlore.dev>
References: <109378@nixpkgs.nixlore.dev> <109378.rc557541917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109378#discussion_r557562311
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/uthenticode/default.nix b/pkgs/development/libraries/uthenticode/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "16j91cki63zk4d7wzwvq8al98l8hmvcdil3vfp44ink4q4bfswkx";
> +  };
> +
> +  patches = [
> +    # adds USE_SYSTEM_GTEST cmake flag, the patch won't be necessary in next versions
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/trailofbits/uthenticode/pull/40.patch";

done
