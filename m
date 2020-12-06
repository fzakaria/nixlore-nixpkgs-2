From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lxd: explicitly load kernel modules
Date: Sun, 06 Dec 2020 09:44:01 +0000
Message-ID: <97692.rc537000604@nixpkgs.nixlore.dev>
In-Reply-To: <97692.patch.c1b8fdf83b9f@nixpkgs.nixlore.dev>
References: <97692@nixpkgs.nixlore.dev> <97692.patch.c1b8fdf83b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97692#discussion_r537000604
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -58,6 +59,8 @@ buildGoPackage rec {
>      installShellCompletion --bash go/src/github.com/lxc/lxd/scripts/bash/lxd-client
>    '';
>  
> +  passthru.tests.lxd = nixosTests.lxd;

Out of curiosity, what does it do?
