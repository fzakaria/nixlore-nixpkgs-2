From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctag: init at 1.0.3
Date: Sat, 18 Mar 2023 03:47:02 +0000
Message-ID: <216402.rc1140921790@nixpkgs.nixlore.dev>
In-Reply-To: <216402.patch.3bc6ed6e7090@nixpkgs.nixlore.dev>
References: <216402@nixpkgs.nixlore.dev> <216402.patch.3bc6ed6e7090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216402#discussion_r1140921790
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cctag/default.nix b/pkgs/development/libraries/cctag/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Detection of CCTag markers made up of concentric circles";
> +    homepage = "https://cctag.readthedocs.io";
> +    license = licenses.mpl20;
> +    platforms = platforms.all;

2 tests fail on aarch64-darwin and x86_64-darwin.
Maybe disable tests and if it still has issues, disable those platforms for now.

https://github.com/NixOS/nixpkgs/pull/216402/checks?check_run_id=12055559999
https://github.com/NixOS/nixpkgs/pull/216402/checks?check_run_id=12055664143
