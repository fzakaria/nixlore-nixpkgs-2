From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] md2gemini: init at 1.8.1
Date: Mon, 29 Mar 2021 07:56:21 +0000
Message-ID: <117917.rc603082805@nixpkgs.nixlore.dev>
In-Reply-To: <117917.patch.b6bb9ebd4148@nixpkgs.nixlore.dev>
References: <117917@nixpkgs.nixlore.dev> <117917.patch.b6bb9ebd4148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117917#discussion_r603082805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4269,6 +4273,13 @@ in {
>  
>    mistune = callPackage ../development/python-modules/mistune { };
>  
> +  mistune_2 = callPackage ../development/python-modules/mistune {
> +    source-info = {
> +      version = "2.0.0a4";
> +      sha256 = "0i6cblmjl58kdmaa21xm0l1ls0kvjpfy45sf73fw3ws6305f628k";

I think it would be clearer if we converted the current default into a generic nix and created a 0.8.nix and a 2.nix file.
