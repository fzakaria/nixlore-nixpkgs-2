From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odmpy: init at 0.8.0; iso639-lang: init at 2.1.0
Date: Thu, 31 Oct 2024 09:40:32 +0000
Message-ID: <248245.rc1824157209@nixpkgs.nixlore.dev>
In-Reply-To: <248245.patch.fdefba1ff809@nixpkgs.nixlore.dev>
References: <248245@nixpkgs.nixlore.dev> <248245.patch.fdefba1ff809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248245#discussion_r1824157209
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1693,6 +1693,8 @@ with pkgs;
>  
>    nominatim = callPackage ../servers/nominatim { };
>  
> +  odmpy = python3Packages.callPackage ../tools/misc/odmpy { };

should be in pkgs/by-name
