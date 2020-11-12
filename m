From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: support alsa
Date: Thu, 12 Nov 2020 01:15:19 +0000
Message-ID: <103485.rc521756899@nixpkgs.nixlore.dev>
In-Reply-To: <103485.rc521686313@nixpkgs.nixlore.dev>
References: <103485@nixpkgs.nixlore.dev> <103485.rc521686313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103485#discussion_r521756899
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -45,7 +45,7 @@ in mkDerivation {
>      qtscript qtwebchannel qtwebengine qtimageformats qtsvg qttools qtwayland
>    ];
>  
> -  runtimeDependencies = optional pulseaudioSupport libpulseaudio;
> +  runtimeDependencies = [ alsaLib ] ++ optional pulseaudioSupport libpulseaudio;

@jonringer Fixed, thanks!
