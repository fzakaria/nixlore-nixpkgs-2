From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf3: 21.12 -> 23.4
Date: Sat, 05 Aug 2023 08:50:41 +0000
Message-ID: <244539.rc1285003763@nixpkgs.nixlore.dev>
In-Reply-To: <244539.patch.dc5cd92e5074@nixpkgs.nixlore.dev>
References: <244539@nixpkgs.nixlore.dev> <244539.patch.dc5cd92e5074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244539#discussion_r1285003763
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/abseil-cpp/202301.nix b/pkgs/development/libraries/abseil-cpp/202301.nix
> @@ -18,13 +19,17 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    cmakeFlags = [
> +    "-DABSL_BUILD_TEST_HELPERS=ON"
> +    "-DABSL_USE_EXTERNAL_GOOGLETEST=ON"

Is this needed for https://github.com/abseil/abseil-cpp/issues/1407? if so please add a comment about it
