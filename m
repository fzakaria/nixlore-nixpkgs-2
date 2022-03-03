From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: enable setting vm mem in buildImage
Date: Thu, 03 Mar 2022 21:54:07 +0000
Message-ID: <162673.rc819092541@nixpkgs.nixlore.dev>
In-Reply-To: <162673.patch.976d703d23d0@nixpkgs.nixlore.dev>
References: <162673@nixpkgs.nixlore.dev> <162673.patch.976d703d23d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162673#discussion_r819092541
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -54,6 +55,7 @@ rec {
>                size = diskSize;
>                fullName = "singularity-run-disk";
>              };
> +            memSize = memSize;

`inherit memSize;`
