From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago 1.6.1 -> 1.8.0
Date: Thu, 14 Jan 2021 07:16:22 +0000
Message-ID: <109339.rc557091166@nixpkgs.nixlore.dev>
In-Reply-To: <109339.patch.bca9aa192a06@nixpkgs.nixlore.dev>
References: <109339@nixpkgs.nixlore.dev> <109339.patch.bca9aa192a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109339#discussion_r557091166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -37,22 +40,28 @@ assert !enableCuda -> (
>  assert enableTcmalloc -> (
>    gperftools != null);
>  
> +assert enableContrib -> (

This is also not required.
