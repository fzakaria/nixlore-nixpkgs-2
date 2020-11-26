From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcb2gcode: init at 2.1.0
Date: Thu, 26 Nov 2020 01:42:24 +0000
Message-ID: <101976.rc530726258@nixpkgs.nixlore.dev>
In-Reply-To: <101976.rc513793896@nixpkgs.nixlore.dev>
References: <101976@nixpkgs.nixlore.dev> <101976.rc513793896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101976#discussion_r530726258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24847,4 +24847,5 @@ in
>  
>    wifi-password = callPackage ../os-specific/darwin/wifi-password {};
>  
> +  pcb2gcode = callPackage ../tools/misc/pcb2gcode {};

@Kritnich Please address this after which I will be merging it.
