From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/team: add home-assistant team
Date: Tue, 06 Apr 2021 14:33:59 +0000
Message-ID: <118633.rc607906139@nixpkgs.nixlore.dev>
In-Reply-To: <118633.rc607848083@nixpkgs.nixlore.dev>
References: <118633@nixpkgs.nixlore.dev> <118633.rc607848083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118633#discussion_r607906139
X-GitHub-Login: dotlambda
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

What a bummer that OpenHAB is written in Java and probably a PITA to compile from source using Nix.
