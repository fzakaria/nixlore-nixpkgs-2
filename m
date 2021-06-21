From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privacyIDEA: 3.5.2 -> 3.6
Date: Mon, 21 Jun 2021 08:55:18 +0000
Message-ID: <127599.rc655195365@nixpkgs.nixlore.dev>
In-Reply-To: <127599.patch.5aad4e73b6c1@nixpkgs.nixlore.dev>
References: <127599@nixpkgs.nixlore.dev> <127599.patch.5aad4e73b6c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127599#discussion_r655195365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13875,6 +13875,8 @@ in
>  
>    premake = premake4;
>  
> +  privacyidea = callPackage ../development/python-modules/privacyidea { };

Can you move the files under application somewhere?
