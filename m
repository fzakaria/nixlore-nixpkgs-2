From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: init at 1.0.674
Date: Fri, 25 Dec 2020 23:23:18 +0000
Message-ID: <107028.rc548921369@nixpkgs.nixlore.dev>
In-Reply-To: <107028.patch.a0a4feb0de05@nixpkgs.nixlore.dev>
References: <107028@nixpkgs.nixlore.dev> <107028.patch.a0a4feb0de05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107028#discussion_r548921369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28908,4 +28908,6 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  checkov = callPackage ../development/tools/analysis/checkov {};

Please sort this into a category.
