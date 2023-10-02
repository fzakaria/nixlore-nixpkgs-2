From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffsubsync: init at 0.4.25
Date: Mon, 02 Oct 2023 00:42:07 +0000
Message-ID: <258465.rc1342216365@nixpkgs.nixlore.dev>
In-Reply-To: <258465@nixpkgs.nixlore.dev>
References: <258465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258465#discussion_r1342216365
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26563,6 +26563,8 @@ with pkgs;
>  
>    felix_remoteshell = callPackage ../servers/felix/remoteshell.nix { };
>  
> +  ffsubsync = callPackage ../tools/video/ffsubsync { };

Use the new [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) format to avoid having to edit this file
