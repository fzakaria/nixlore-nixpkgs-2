From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geopard: init at 1.4.0
Date: Tue, 10 Oct 2023 14:43:51 +0000
Message-ID: <260205.rc1352673419@nixpkgs.nixlore.dev>
In-Reply-To: <260205.rc1352527024@nixpkgs.nixlore.dev>
References: <260205@nixpkgs.nixlore.dev> <260205.rc1352527024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260205#discussion_r1352673419
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8518,6 +8518,8 @@ with pkgs;
>  
>    geonkick = callPackage ../applications/audio/geonkick { };
>  
> +  geopard = callPackage ../applications/networking/browsers/geopard {};

you still have two commits. maybe removing the older one helps.
