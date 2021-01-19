From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unciv: init at 3.12.8
Date: Tue, 19 Jan 2021 07:26:19 +0000
Message-ID: <91123.rc559961257@nixpkgs.nixlore.dev>
In-Reply-To: <91123.rc559823349@nixpkgs.nixlore.dev>
References: <91123@nixpkgs.nixlore.dev> <91123.rc559823349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91123#discussion_r559961257
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unciv/default.nix b/pkgs/games/unciv/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  version = "3.12.8";
> +
> +  src = fetchurl {
> +    url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
> +    sha256 = "178lasa6ahwg2s2hamm13yysg42qm13v6a9pgs6nm66np93nskc7";
> +  };
> +
> +  phases = "installPhase";

Why? How to disable unwanted phase? Do you have link to doc describing this? I just used what I saw in existing jre packages back then. Isvthere uptodate coding standard for nix packages?
