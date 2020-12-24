From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-planner: init at version 1.3.74
Date: Thu, 24 Dec 2020 22:07:41 +0000
Message-ID: <107545.rc548755115@nixpkgs.nixlore.dev>
In-Reply-To: <107545.patch.54c2534c3bd7@nixpkgs.nixlore.dev>
References: <107545@nixpkgs.nixlore.dev> <107545.patch.54c2534c3bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107545#discussion_r548755115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mission-planner/default.nix b/pkgs/applications/science/robotics/mission-planner/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    # create target directoryies
> +    mkdir -p $out/{bin,opt/mission-planner}
> +    
> +    # install icon & desktopitem
> +    install -m 444 -D mpdesktop150.png $out/share/icons/mission-planner.png
> +    cp -r ${desktopItem}/share/applications $out/share/
> +
> +    # install MissionPlanner

```suggestion
```
