From: "cornedor" <cornedor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: 13.13.2 -> 13.15.1
Date: Tue, 03 Oct 2023 20:52:28 +0000
Message-ID: <258854.rc1344725850@nixpkgs.nixlore.dev>
In-Reply-To: <258854.patch.b069f0f67ea1@nixpkgs.nixlore.dev>
References: <258854@nixpkgs.nixlore.dev> <258854.patch.b069f0f67ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258854#discussion_r1344725850
X-GitHub-Login: cornedor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -18,7 +18,7 @@ let
>    availableBinaries = {
>      x86_64-linux = {
>        platform = "linux-x64";
> -      checksum = "sha256-9o0nprGcJhudS1LNm+T7Vf0Dwd1RBauYKI+w1FBQ3ZM=";
> +      checksum = "sha256-361Iv3Mt1FnRykt16GYrScojH/1wdU8w+ogERYAWSp0=";
>      };
>      aarch64-linux = {
>        platform = "linux-arm64";

I think you still need to update the linux-arm hash.
