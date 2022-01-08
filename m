From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sat, 08 Jan 2022 12:45:22 +0000
Message-ID: <120479.rc780665820@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc636041384@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc636041384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r780665820
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23533,6 +23533,8 @@ in
>      opencv = python3Packages.opencv3;
>    };
>  
> +  manim-community = python3Packages.callPackage ../applications/video/manim-community { };

done
