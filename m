From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.xapps: 1.8.9 -> 2.0.6
Date: Tue, 26 Jan 2021 22:30:22 +0000
Message-ID: <110890.rc564878600@nixpkgs.nixlore.dev>
In-Reply-To: <110890.patch.1d594486bdc1@nixpkgs.nixlore.dev>
References: <110890@nixpkgs.nixlore.dev> <110890.patch.1d594486bdc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110890#discussion_r564878600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
> @@ -22,22 +22,15 @@
> [...]
>    pname = "xapps";
> -  version = "1.8.9";
> +  version = "2.0.6";
>  
>    outputs = [ "out" "dev" ];
>  
> -  patches = [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
