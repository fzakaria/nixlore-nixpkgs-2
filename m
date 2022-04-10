From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipecontrol: init at 0.2.2
Date: Sun, 10 Apr 2022 19:26:13 +0000
Message-ID: <164808.rc846830695@nixpkgs.nixlore.dev>
In-Reply-To: <164808.rc835905392@nixpkgs.nixlore.dev>
References: <164808@nixpkgs.nixlore.dev> <164808.rc835905392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164808#discussion_r846830695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pipecontrol/default.nix b/pkgs/applications/audio/pipecontrol/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +  buildInputs = [
> +    pipewire
> +    qtbase
> +    kirigami2
> +    kcoreaddons
> +    ki18n
> +    qttools

yeah, only qttools.
