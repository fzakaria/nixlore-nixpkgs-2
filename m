From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfft: init at 3.5.3
Date: Mon, 02 Oct 2023 03:13:02 +0000
Message-ID: <257443.rc1342252348@nixpkgs.nixlore.dev>
In-Reply-To: <257443@nixpkgs.nixlore.dev>
References: <257443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257443#discussion_r1342252348
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24307,6 +24307,8 @@ with pkgs;
>  
>    newt = callPackage ../development/libraries/newt { python = python3; };
>  
> +  nfft = callPackage ../development/libraries/nfft { };

Use the new [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) format to avoid having to edit this file
