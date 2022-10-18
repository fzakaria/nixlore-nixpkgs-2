From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: 1.8.4 -> 1.8.6
Date: Tue, 18 Oct 2022 10:53:53 +0000
Message-ID: <196446.rc998046155@nixpkgs.nixlore.dev>
In-Reply-To: <196446.rc997979329@nixpkgs.nixlore.dev>
References: <196446@nixpkgs.nixlore.dev> <196446.rc997979329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196446#discussion_r998046155
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -74,13 +74,13 @@ let
> [...]
> +              version = "1.8.5";
>  
>                src = fetchFromGitHub {
>                  owner = "OctoPrint";
>                  repo = "OctoPrint";
>                  rev = version;
> -                hash = "sha256-oYP+K7WBkYP7gajXZdbZso17u+GeyrIgEbhNjwRXbAo=";
> +                hash = "sha256-dwDx8ktUeva7a1AZJuIdsk4GvZGm3HNDXfsVR0OuscU=";

I can look into this later. Maybe they force-pushed on the tag..
