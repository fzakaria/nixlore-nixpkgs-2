From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipr: init at 0.0.12
Date: Fri, 07 Aug 2020 00:37:37 +0000
Message-ID: <94810.rc466757765@nixpkgs.nixlore.dev>
In-Reply-To: <94810.patch.416cfc71c0dd@nixpkgs.nixlore.dev>
References: <94810@nixpkgs.nixlore.dev> <94810.patch.416cfc71c0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94810#discussion_r466757765
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22758,6 +22758,8 @@ in
>  
>    synergyWithoutGUI = synergy.override { withGUI = false; };
>  
> +  pipr = callPackage ../applications/misc/pipr { };

The file is somehwat sorted alphabetically, can you please try and find a better spot to put this?
