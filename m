From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapmaker-luban: init at 4.0.3
Date: Tue, 02 Nov 2021 19:11:18 +0000
Message-ID: <144156.rc741390796@nixpkgs.nixlore.dev>
In-Reply-To: <144156.patch.74551fd199c4@nixpkgs.nixlore.dev>
References: <144156@nixpkgs.nixlore.dev> <144156.patch.74551fd199c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144156#discussion_r741390796
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27989,6 +27989,16 @@ with pkgs;
>  
>    prusa-slicer = callPackage ../applications/misc/prusa-slicer { };
>  
> +  snapmaker-luban = callPackage ../applications/misc/snapmaker-luban {

This section seems to cover prusa slicer tools so I'd probably move this somewhere else
