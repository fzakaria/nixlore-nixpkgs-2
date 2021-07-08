From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Thu, 08 Jul 2021 10:23:55 +0000
Message-ID: <128145.rc666066955@nixpkgs.nixlore.dev>
In-Reply-To: <128145.rc659191553@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev> <128145.rc659191553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r666066955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4068,6 +4074,8 @@ in {
>  
>    libtorrent-rasterbar = (toPythonModule (pkgs.libtorrent-rasterbar.override { inherit python; })).python;
>  
> +  libtorrent-rasterbar-1_2_x = (toPythonModule (pkgs.libtorrent-rasterbar-1_2_x.override { inherit python; })).python;

https://github.com/NixOS/nixpkgs/blob/a07c903e121ff73e11637aa479b9f7ce7ce32cf6/pkgs/applications/misc/privacyidea/default.nix#L8
