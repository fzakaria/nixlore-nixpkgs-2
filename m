From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-pipewire-audio-capture: init at 1.0.4
Date: Fri, 15 Jul 2022 14:21:11 +0000
Message-ID: <179459.rc922214795@nixpkgs.nixlore.dev>
In-Reply-To: <179459.patch.7dcc180336fc@nixpkgs.nixlore.dev>
References: <179459@nixpkgs.nixlore.dev> <179459.patch.7dcc180336fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179459#discussion_r922214795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
> @@ -10,4 +10,5 @@
>    looking-glass-obs = callPackage ./looking-glass-obs.nix {};
>    obs-nvfbc = callPackage ./obs-nvfbc.nix {};
>    obs-vkcapture = callPackage ./obs-vkcapture.nix {};
> +  obs-pipewire-audio-capture = callPackage ./obs-pipewire-audio-capture.nix {};

```suggestion
  obs-pipewire-audio-capture = callPackage ./obs-pipewire-audio-capture.nix {};
  obs-vkcapture = callPackage ./obs-vkcapture.nix {};
```
