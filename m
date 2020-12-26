From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-planner: init at version 1.3.74
Date: Sat, 26 Dec 2020 18:54:13 +0000
Message-ID: <107545.rc549020148@nixpkgs.nixlore.dev>
In-Reply-To: <107545.rc548887729@nixpkgs.nixlore.dev>
References: <107545@nixpkgs.nixlore.dev> <107545.rc548887729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107545#discussion_r549020148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mission-planner/default.nix b/pkgs/applications/science/robotics/mission-planner/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    longDescription = ''
> +      Full-featured ground station application for the ArduPilot open source
> +      autopilot project.  Lets you both flash, configure and control ArduPilot
> +      Plane, Copter and Rover targets.
> +    '';
> +    homepage = http://www.gnu.org/software/hello/manual/;
> +    license = licenses.gpl3Plus;
> +    maintainers = [ maintainers.wucke13 ];

This makes it easier adding new maintainers and a style which is preferred by me, too.
