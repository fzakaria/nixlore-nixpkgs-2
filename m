From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unused: init at 0.2.1
Date: Sat, 19 Dec 2020 07:53:28 +0000
Message-ID: <107077.rc546207733@nixpkgs.nixlore.dev>
In-Reply-To: <107077.patch.fcd5acb9e27e@nixpkgs.nixlore.dev>
References: <107077@nixpkgs.nixlore.dev> <107077.patch.fcd5acb9e27e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107077#discussion_r546207733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28939,4 +28939,6 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  unused = callPackage ../development/tools/unused {};

Please do not put this at the end of the package list but sort it in a fitting category and in that alphabetically.
