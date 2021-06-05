From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veikk-linux-driver-gui: init at 2.0
Date: Sat, 05 Jun 2021 22:55:55 +0000
Message-ID: <125859.rc646045612@nixpkgs.nixlore.dev>
In-Reply-To: <125859.patch.19f80f0d3270@nixpkgs.nixlore.dev>
References: <125859@nixpkgs.nixlore.dev> <125859.patch.19f80f0d3270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125859#discussion_r646045612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31806,4 +31806,9 @@ in
>    zthrottle = callPackage ../tools/misc/zthrottle { };
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  veikk-linux-driver-gui = callPackage ../os-specific/linux/veikk/gui {

Please sort this into a fitting category and sort there alphabetically.
