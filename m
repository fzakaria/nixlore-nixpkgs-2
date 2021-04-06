From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/team: add home-assistant team
Date: Tue, 06 Apr 2021 13:27:45 +0000
Message-ID: <118633.rc607848083@nixpkgs.nixlore.dev>
In-Reply-To: <118633.patch.df34ff2a7b20@nixpkgs.nixlore.dev>
References: <118633@nixpkgs.nixlore.dev> <118633.patch.df34ff2a7b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118633#discussion_r607848083
X-GitHub-Login: Mic92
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

@peterhoeg are you still using this?
