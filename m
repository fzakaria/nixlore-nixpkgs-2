From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Mon, 25 Oct 2021 16:42:26 +0000
Message-ID: <141264.rc735779459@nixpkgs.nixlore.dev>
In-Reply-To: <141264.rc735726429@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.rc735726429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r735779459
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3477,8 +3477,6 @@ with pkgs;
>  
>    replay-sorcery = callPackage ../tools/video/replay-sorcery { };
>  
> -  ring-daemon = callPackage ../applications/networking/instant-messengers/ring-daemon { };

good question. i find examples for both in nixpkgs. a new policy is needed

i would use an alias for now and open an issue to discuss it
