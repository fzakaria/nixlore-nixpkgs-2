From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] aws-sdk-cpp: 1.8.130 -> 1.9.119, init new dependency packages
Date: Tue, 12 Oct 2021 18:40:04 +0000
Message-ID: <141014.rc727398659@nixpkgs.nixlore.dev>
In-Reply-To: <141014.patch.4786f9e8453c@nixpkgs.nixlore.dev>
References: <141014@nixpkgs.nixlore.dev> <141014.patch.4786f9e8453c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141014#discussion_r727398659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-crt-cpp/default.nix b/pkgs/development/libraries/aws-crt-cpp/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "-DCMAKE_SKIP_BUILD_RPATH=OFF"
> +    "-DBUILD_SHARED_LIBS=ON"
> +  ];
> +
> +  meta = with lib; {
> +    description = "C++ wrapper around the aws-c-* libraries";
> +    license = licenses.asl20;
> +    platforms = platforms.unix;

homepage
