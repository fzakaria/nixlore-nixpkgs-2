From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Batch update aws packages
Date: Mon, 01 Aug 2022 14:11:36 +0000
Message-ID: <180422.rc934578576@nixpkgs.nixlore.dev>
In-Reply-To: <180422.rc934475207@nixpkgs.nixlore.dev>
References: <180422@nixpkgs.nixlore.dev> <180422.rc934475207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180422#discussion_r934578576
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-crt-cpp/default.nix b/pkgs/development/libraries/aws-crt-cpp/default.nix
> @@ -17,30 +17,21 @@
> [...]
>      # Correct include path for split outputs.
>      # https://github.com/awslabs/aws-crt-cpp/pull/325
>      ./0001-build-Make-includedir-properly-overrideable.patch
> -
> -    # Fix build with new input stream api
> -    # https://github.com/awslabs/aws-crt-cpp/pull/341
> -    # Remove with next release
> -    (fetchpatch {

Done
