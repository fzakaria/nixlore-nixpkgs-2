From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] velero: add darwin as supported platform
Date: Tue, 23 Mar 2021 01:32:30 +0000
Message-ID: <117278.rc599183491@nixpkgs.nixlore.dev>
In-Reply-To: <117278.patch.c444a4a3ed29@nixpkgs.nixlore.dev>
References: <117278@nixpkgs.nixlore.dev> <117278.patch.c444a4a3ed29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117278#discussion_r599183491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/velero/default.nix b/pkgs/applications/networking/cluster/velero/default.nix
> @@ -40,6 +40,6 @@ buildGoModule rec {
>        "https://github.com/vmware-tanzu/velero/releases/tag/v${version}";
>      license = licenses.asl20;
>      maintainers = [ maintainers.mbode maintainers.bryanasdev000 ];
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

This should be platforms.unix.
