From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] barman: 2.12 -> 2.15
Date: Sat, 23 Oct 2021 12:13:35 +0000
Message-ID: <142098.rc734963543@nixpkgs.nixlore.dev>
In-Reply-To: <142098.rc731252776@nixpkgs.nixlore.dev>
References: <142098@nixpkgs.nixlore.dev> <142098.rc731252776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142098#discussion_r734963543
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1414,7 +1414,7 @@ with pkgs;
>  
>    automirror = callPackage ../tools/misc/automirror { };
>  
> -  barman = python3Packages.callPackage ../tools/misc/barman { };
> +  barman = python39Packages.callPackage ../tools/misc/barman { };

Hey thanks for the thoughtful reply. That makes sense. 
I wonder if it's a better solution to keep the version dependencies within the package itself, so when the version is bumped it's explicit that the python version might need to be bumped also?
