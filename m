From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] CLOSED shavee: init at 0.5.1
Date: Wed, 05 Apr 2023 04:17:36 +0000
Message-ID: <220515.rc1158001713@nixpkgs.nixlore.dev>
In-Reply-To: <220515.patch.f74e4d2d6549@nixpkgs.nixlore.dev>
References: <220515@nixpkgs.nixlore.dev> <220515.patch.f74e4d2d6549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220515#discussion_r1158001713
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33445,9 +33445,13 @@ with pkgs;
>    sfxr-qt = libsForQt5.callPackage ../applications/audio/sfxr-qt { };
>  
>    shadowfox = callPackage ../tools/networking/shadowfox { };
> -
> +

The newlines around the statement seems to contain whitespaces, what is disliked by the editorconfig checks
