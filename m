From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grpcio: 1.48.1 -> 1.49.1
Date: Wed, 28 Sep 2022 23:08:15 +0000
Message-ID: <193352.rc982930387@nixpkgs.nixlore.dev>
In-Reply-To: <193352.patch.7399b9f0cf95@nixpkgs.nixlore.dev>
References: <193352@nixpkgs.nixlore.dev> <193352.patch.7399b9f0cf95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193352#discussion_r982930387
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/abseil-cpp/202206.nix b/pkgs/development/libraries/abseil-cpp/202206.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    description = "An open-source collection of C++ code designed to augment the C++ standard library";
> +    homepage = "https://abseil.io/";
> +    license = licenses.asl20;
> +    platforms = platforms.all;
> +    maintainers = [ maintainers.andersk ];

I hope it's fine I'm keeping you as maintainer for the new version.
