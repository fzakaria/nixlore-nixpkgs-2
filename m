From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago 1.6.1 -> 1.8.0
Date: Thu, 14 Jan 2021 14:13:52 +0000
Message-ID: <109339.rc557423452@nixpkgs.nixlore.dev>
In-Reply-To: <109339.rc557091166@nixpkgs.nixlore.dev>
References: <109339@nixpkgs.nixlore.dev> <109339.rc557091166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109339#discussion_r557423452
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -37,22 +40,28 @@ assert !enableCuda -> (
>  assert enableTcmalloc -> (
>    gperftools != null);
>  
> +assert enableContrib -> (

Thanks, I've adjusted this and the documentation.
