From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 06 Mar 2023 21:33:50 +0000
Message-ID: <193679.rc1127056531@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1126877904@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1126877904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1127056531
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10333,6 +10333,9 @@ with pkgs;
>  
>    smart-wallpaper = callPackage ../tools/X11/smart-wallpaper { };
>  
> +  nwaku = callPackage ../tools/security/nwaku { };
> +  nim-waku = nwaku;

Because that's the old name of the project which is still in usage here and there.
