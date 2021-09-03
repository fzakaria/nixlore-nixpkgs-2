From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Fri, 03 Sep 2021 20:23:26 +0000
Message-ID: <135789.rc702143698@nixpkgs.nixlore.dev>
In-Reply-To: <135789.patch.cc0ac2c9d438@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev> <135789.patch.cc0ac2c9d438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#discussion_r702143698
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23705,6 +23705,10 @@ with pkgs;
>  
>    cipher = callPackage ../applications/misc/cipher { };
>  
> +  ciscoPacketTracer7 = callPackage ../applications/networking/cisco-packet-tracer/cisco-packet-tracer7.nix { };

Name files as version only (ie. `7.nix`) to avoid repetition, `cisco-packet-tracer` is already in folder.
