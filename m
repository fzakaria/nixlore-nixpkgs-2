From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira-code: only extract the variable font
Date: Sun, 10 Jan 2021 06:11:39 +0000
Message-ID: <108913.rc554517810@nixpkgs.nixlore.dev>
In-Reply-To: <108913.rc554516955@nixpkgs.nixlore.dev>
References: <108913@nixpkgs.nixlore.dev> <108913.rc554516955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108913#discussion_r554517810
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-code/default.nix b/pkgs/data/fonts/fira-code/default.nix
> @@ -2,17 +2,19 @@
> [...]
>    postFetch = ''
>      mkdir -p $out/share/fonts
> -    unzip -j $downloadedFile \*.ttf -d $out/share/fonts/truetype
> +    unzip -j $downloadedFile '*-VF.ttf' -d $out/share/fonts/truetype
>    '';
>  
> -  sha256 = "16v62wj872ba4w7qxn4l6zjgqh7lrpwh1xax1bp1x9dpz08mnq06";
> +  sha256 = "1wbfjgvr9m5azl5w49y0hpqzgcraw6spd1wnxgxlzfx57x6gcw0k";

My mistake. I probably forgot to update the hash on my initial try and the current package got reused because of it.
