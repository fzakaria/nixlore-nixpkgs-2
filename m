From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.3.2 -> 5.4.0
Date: Tue, 10 Jan 2023 05:42:23 +0000
Message-ID: <207870.rc1065352246@nixpkgs.nixlore.dev>
In-Reply-To: <207870.patch.c8bc2f2c0d4a@nixpkgs.nixlore.dev>
References: <207870@nixpkgs.nixlore.dev> <207870.patch.c8bc2f2c0d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207870#discussion_r1065352246
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bazel-watcher/default.nix b/pkgs/development/tools/bazel-watcher/default.nix
> @@ -81,7 +81,7 @@ buildBazelPackage rec {
>        rm -rf $bazelOut/external/com_google_protobuf
>      '';
>  
> -    sha256 = "sha256-R+Hc9ldYcKgAXETKr2+Hk7IrjJ93WkrjyJ1SQRoM9V4=";
> +    sha256 = lib.fakeHash; # "sha256-AiSUwoa0JKChSSPSi1EWTpUKQggmOsjLB6fRMCAgUyE=";

You forgot this.
