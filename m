From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] aws-sdk-cpp: 1.8.130 -> 1.9.119, init new dependency packages
Date: Tue, 12 Oct 2021 18:38:05 +0000
Message-ID: <141014.rc727397451@nixpkgs.nixlore.dev>
In-Reply-To: <141014.patch.bc62bf52e34f@nixpkgs.nixlore.dev>
References: <141014@nixpkgs.nixlore.dev> <141014.patch.bc62bf52e34f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141014#discussion_r727397451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-c-auth/default.nix b/pkgs/development/libraries/aws-c-auth/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DCMAKE_SKIP_BUILD_RPATH=OFF"
> +    "-DBUILD_SHARED_LIBS=ON"
> +  ];
> +
> +  meta = with lib; {
> +    description = "C99 library implementation of AWS client-side authentication";

Missing homepage.
