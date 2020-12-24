From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-planner: init at version 1.3.74
Date: Thu, 24 Dec 2020 22:36:30 +0000
Message-ID: <107545.rc548757940@nixpkgs.nixlore.dev>
In-Reply-To: <107545.rc548755077@nixpkgs.nixlore.dev>
References: <107545@nixpkgs.nixlore.dev> <107545.rc548755077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107545#discussion_r548757940
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mission-planner/default.nix b/pkgs/applications/science/robotics/mission-planner/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper mono6 unzip ];
> +  sourceRoot = ".";
> +
> +  AOT_FILES = [ "MissionPlanner.exe" "MissionPlanner.*.dll" ];
> +
> +  buildPhase = ''
> +    for file in $AOT_FILES
> +    do

What is the rational here? What makes one better than the other in you point of view?
