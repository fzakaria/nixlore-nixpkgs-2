From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.15.2 -> 0.16.0
Date: Wed, 02 Aug 2023 07:25:11 +0000
Message-ID: <246614.rc1281503003@nixpkgs.nixlore.dev>
In-Reply-To: <246614.rc1281055426@nixpkgs.nixlore.dev>
References: <246614@nixpkgs.nixlore.dev> <246614.rc1281055426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246614#discussion_r1281503003
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
> @@ -26,7 +26,7 @@ buildGoModule rec {
>    passthru.tests.restic = nixosTests.restic;
>  
>    postPatch = ''
> -    rm cmd/restic/integration_fuse_test.go
> +    rm cmd/restic/cmd_mount_integration_test.go

So the problem solved by the removal of this file is Mac specific?
