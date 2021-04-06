From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/team: add home-assistant team
Date: Tue, 06 Apr 2021 13:28:15 +0000
Message-ID: <118633.rc607848519@nixpkgs.nixlore.dev>
In-Reply-To: <118633.patch.dc8458345229@nixpkgs.nixlore.dev>
References: <118633@nixpkgs.nixlore.dev> <118633.patch.dc8458345229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118633#discussion_r607848519
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
> @@ -21,6 +21,6 @@ buildPythonPackage rec {
>      description = "Polymer frontend for Home Assistant";
>      homepage = "https://github.com/home-assistant/home-assistant-polymer";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ globin ];
> +    maintainers = with maintainers; [ globin ] ++ teams.home-assistant.members;

@globin same as above.
