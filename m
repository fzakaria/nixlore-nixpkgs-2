From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolliedelayxt.lv2: init at unstable-2017-10-25
Date: Tue, 11 Jul 2023 20:08:28 +0000
Message-ID: <180997.rc1260226739@nixpkgs.nixlore.dev>
In-Reply-To: <180997.rc1257664210@nixpkgs.nixlore.dev>
References: <180997@nixpkgs.nixlore.dev> <180997.rc1257664210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180997#discussion_r1260226739
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2172,6 +2172,8 @@ with pkgs;
>  
>    bmap-tools = callPackage ../tools/misc/bmap-tools { };
>  
> +  bolliedelayxt.lv2 = callPackage ../applications/audio/bolliedelayxt.lv2 { };

Thanks!
