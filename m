From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesomebump: 5.1 -> 5.1.1
Date: Mon, 18 Jan 2021 13:18:05 +0000
Message-ID: <91040.rc559560417@nixpkgs.nixlore.dev>
In-Reply-To: <91040.patch.816386eda576@nixpkgs.nixlore.dev>
References: <91040@nixpkgs.nixlore.dev> <91040.patch.816386eda576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91040#discussion_r559560417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/awesomebump/default.nix b/pkgs/applications/graphics/awesomebump/default.nix
> @@ -2,12 +2,12 @@
>  
>  
>  let
> -  version = "5.1";
> +  version = "5.1.1";
>  
>    src = fetchgit {

Please use fetchFromGitHub.
