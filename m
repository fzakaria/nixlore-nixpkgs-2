From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Mon, 25 Oct 2021 16:21:45 +0000
Message-ID: <141264.rc735763219@nixpkgs.nixlore.dev>
In-Reply-To: <141264.rc735726429@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.rc735726429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r735763219
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3477,8 +3477,6 @@ with pkgs;
>  
>    replay-sorcery = callPackage ../tools/video/replay-sorcery { };
>  
> -  ring-daemon = callPackage ../applications/networking/instant-messengers/ring-daemon { };

Should I add an alias pointing ring-daemon to jami-daemon or throw an error?
