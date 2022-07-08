From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: add support for pipewire-jack
Date: Fri, 08 Jul 2022 01:23:58 +0000
Message-ID: <179179.rc916386772@nixpkgs.nixlore.dev>
In-Reply-To: <179179.rc916384742@nixpkgs.nixlore.dev>
References: <179179@nixpkgs.nixlore.dev> <179179.rc916384742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179179#discussion_r916386772
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29577,7 +29577,9 @@ with pkgs;
>  
>    rdup = callPackage ../tools/backup/rdup { };
>  
> -  reaper = callPackage ../applications/audio/reaper { };
> +  reaper = callPackage ../applications/audio/reaper {
> +    jackLibrary = libjack; # Another option is "pipewire.jack".

Stupid typo - thank you very much!
