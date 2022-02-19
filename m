From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fiblary3: init at 0.1.12
Date: Sat, 19 Feb 2022 19:48:48 +0000
Message-ID: <114049.rc810530700@nixpkgs.nixlore.dev>
In-Reply-To: <114049.rc810526310@nixpkgs.nixlore.dev>
References: <114049@nixpkgs.nixlore.dev> <114049.rc810526310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114049#discussion_r810530700
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2833,6 +2833,10 @@ in {
>  
>    ffmpeg-progress-yield = callPackage ../development/python-modules/ffmpeg-progress-yield { };
>  
> +  fiblary3 = self.fiblary3-fork;

Actually I just removed it, there was no need for it.
