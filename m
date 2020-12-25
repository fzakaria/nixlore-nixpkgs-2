From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-planner: init at version 1.3.74
Date: Fri, 25 Dec 2020 16:14:59 +0000
Message-ID: <107545.rc548889106@nixpkgs.nixlore.dev>
In-Reply-To: <107545.rc548887718@nixpkgs.nixlore.dev>
References: <107545@nixpkgs.nixlore.dev> <107545.rc548887718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107545#discussion_r548889106
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mission-planner/default.nix b/pkgs/applications/science/robotics/mission-planner/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "An ArduPilot ground station";
> +    longDescription = ''
> +      Full-featured ground station application for the ArduPilot open source
> +      autopilot project.  Lets you both flash, configure and control ArduPilot
> +      Plane, Copter and Rover targets.
> +    '';
> +    homepage = http://www.gnu.org/software/hello/manual/;

Oh no, that's a nifty one :D
