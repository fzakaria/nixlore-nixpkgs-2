From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] aws-sdk-cpp: 1.8.130 -> 1.9.119, init new dependency packages
Date: Tue, 12 Oct 2021 18:39:51 +0000
Message-ID: <141014.rc727398562@nixpkgs.nixlore.dev>
In-Reply-To: <141014.patch.b01ae7ae3550@nixpkgs.nixlore.dev>
References: <141014@nixpkgs.nixlore.dev> <141014.patch.b01ae7ae3550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141014#discussion_r727398562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-c-s3/default.nix b/pkgs/development/libraries/aws-c-s3/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cmakeFlags = [
> +    "-DCMAKE_SKIP_BUILD_RPATH=OFF"
> +    "-DBUILD_SHARED_LIBS=ON"
> +  ];
> +
> +  meta = with lib; {
> +    description = "C99 library implementation for communicating with the S3 service";
> +    license = licenses.asl20;

homepage
