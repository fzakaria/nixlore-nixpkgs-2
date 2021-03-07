From: "gspia" <gspia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Sun, 07 Mar 2021 09:55:58 +0000
Message-ID: <115270.rc589004324@nixpkgs.nixlore.dev>
In-Reply-To: <115270.rc588908756@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.rc588908756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r589004324
X-GitHub-Login: gspia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23393,6 +23393,8 @@ in
>      ffmpeg = ffmpeg_2;
>    };
>  
> +  kitsas = qt5.callPackage ../applications/office/kitsas { };

And this one too.
