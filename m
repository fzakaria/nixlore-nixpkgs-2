From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/team: add home-assistant team
Date: Tue, 06 Apr 2021 13:45:13 +0000
Message-ID: <118633.rc607862567@nixpkgs.nixlore.dev>
In-Reply-To: <118633.rc607848083@nixpkgs.nixlore.dev>
References: <118633@nixpkgs.nixlore.dev> <118633.rc607848083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118633#discussion_r607862567
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/appdaemon.nix b/pkgs/servers/home-assistant/appdaemon.nix
> @@ -82,6 +82,6 @@ in python.pkgs.buildPythonApplication rec {
>      description = "Sandboxed Python execution environment for writing automation apps for Home Assistant";
>      homepage = "https://github.com/AppDaemon/appdaemon";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ peterhoeg ];
> +    maintainers = with maintainers; [ peterhoeg ] ++ teams.home-assistant.members;

I am not - I moved everything over to `openhab` when HA upstream mentioned that GUI is the way to go. And since openhab upstream is keeping configuration via files a first class citizen (and simply generating all the various data from a single source is awesome) I don't foresee coming back to HA.
