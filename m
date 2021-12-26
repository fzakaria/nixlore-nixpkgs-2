From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrent7z: init at 1.3
Date: Sun, 26 Dec 2021 18:05:10 +0000
Message-ID: <152228.rc775270547@nixpkgs.nixlore.dev>
In-Reply-To: <152228.rc775268679@nixpkgs.nixlore.dev>
References: <152228@nixpkgs.nixlore.dev> <152228.rc775268679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152228#discussion_r775270547
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10264,6 +10264,8 @@ with pkgs;
>  
>    touchegg = callPackage ../tools/inputmethods/touchegg { };
>  
> +  torrent7z = ../tools/archivers/torrent7z { };

oops, big mistake. thanks for mentioning
