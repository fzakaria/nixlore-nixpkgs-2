From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [skip treewide] treewide: treefmt with nixpkgs-fmt
Date: Sat, 27 Nov 2021 23:27:27 +0000
Message-ID: <147623.rc757821366@nixpkgs.nixlore.dev>
In-Reply-To: <147623.rc757819647@nixpkgs.nixlore.dev>
References: <147623@nixpkgs.nixlore.dev> <147623.rc757819647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147623#discussion_r757821366
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/treefmt.toml b/treefmt.toml
> @@ -0,0 +1,6 @@
> +[formatter.nix]
> +command = "nixpkgs-fmt"
> +includes = ["*.nix"]
> +excludes = [

Thanks for this pointer. Added.
