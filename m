From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: propagate aws-crt-cpp
Date: Wed, 20 Oct 2021 07:37:31 +0000
Message-ID: <142306.rc732493217@nixpkgs.nixlore.dev>
In-Reply-To: <142306.patch.3527b88d6071@nixpkgs.nixlore.dev>
References: <142306@nixpkgs.nixlore.dev> <142306.patch.3527b88d6071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142306#discussion_r732493217
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
> @@ -57,6 +56,7 @@ stdenv.mkDerivation rec {
>      aws-c-common
>      aws-checksums
>      s2n-tls

All the other propagatedBuildInputs can be removed now that they're propagated via the aws-crt-cpp wrapper
