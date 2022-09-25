From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fire: init at 1.0.0.3
Date: Sun, 25 Sep 2022 13:46:28 +0000
Message-ID: <188515.rc979409583@nixpkgs.nixlore.dev>
In-Reply-To: <188515.rc979330216@nixpkgs.nixlore.dev>
References: <188515@nixpkgs.nixlore.dev> <188515.rc979330216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188515#discussion_r979409583
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27532,6 +27532,10 @@ with pkgs;
>  
>    filezilla = callPackage ../applications/networking/ftp/filezilla { };
>  
> +  fire = callPackage ../applications/audio/fire {
> +    inherit (darwin.apple_sdk.frameworks) Cocoa WebKit CoreServices DiscRecording CoreAudioKit;

Also needed some additional dependencies, fixed now.
