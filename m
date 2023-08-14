From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix some recent issues with the iso image
Date: Mon, 14 Aug 2023 23:55:17 +0000
Message-ID: <249218.rc1294068801@nixpkgs.nixlore.dev>
In-Reply-To: <249218.patch.2de1bd778ccc@nixpkgs.nixlore.dev>
References: <249218@nixpkgs.nixlore.dev> <249218.patch.2de1bd778ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249218#discussion_r1294068801
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -185,10 +185,14 @@ let
> [...]
>        #"3840x2160"
>        #"2560x1440"
> +      "1920x1200"
>        "1920x1080"
>        "1366x768"
> +      "1280x800"
>        "1280x720"
> +      "1200x1920"

90° panel-native resolution for 16:10 1080p class displays
