From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compsize: 1.3 -> 1.4
Date: Thu, 21 Jan 2021 13:43:22 +0000
Message-ID: <110316.rc561889287@nixpkgs.nixlore.dev>
In-Reply-To: <110316.patch.19dcf599feb3@nixpkgs.nixlore.dev>
References: <110316@nixpkgs.nixlore.dev> <110316.patch.19dcf599feb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110316#discussion_r561889287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/compsize/default.nix b/pkgs/os-specific/linux/compsize/default.nix
> @@ -2,13 +2,13 @@
> [...]
> -    repo = "compsize";
> +    repo = pname;
>      rev = "v${version}";
> -    sha256 = "1c69whla844nwis30jxbj00zkpiw3ccndhkmzjii8av5358mjn43";
> +    sha256 = "0gk2vibfl9fh7biznlbr3dwknrwbm5q5602q95jbjvk185g9z126";
>    };
>  
>    buildInputs = [ btrfs-progs ];

It would be cool if you could update the license to gpl2Only or gpl2Plus.
