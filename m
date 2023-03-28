From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctag: init at 1.0.3
Date: Tue, 28 Mar 2023 21:32:34 +0000
Message-ID: <216402.rc1151172555@nixpkgs.nixlore.dev>
In-Reply-To: <216402.rc1140921790@nixpkgs.nixlore.dev>
References: <216402@nixpkgs.nixlore.dev> <216402.rc1140921790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216402#discussion_r1151172555
X-GitHub-Login: hesiod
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

I disabled the tests now, the library itself should compile just fine
