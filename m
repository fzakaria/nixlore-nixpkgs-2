From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/home-assistant: NixOS is an unsupported installation method
Date: Tue, 15 Jun 2021 13:42:07 +0000
Message-ID: <126895.rc651803762@nixpkgs.nixlore.dev>
In-Reply-To: <126895.rc651798746@nixpkgs.nixlore.dev>
References: <126895@nixpkgs.nixlore.dev> <126895.rc651798746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126895#discussion_r651803762
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -799,6 +799,7 @@ in with py.pkgs; buildPythonApplication rec {
>      tests = {
>        inherit (nixosTests) home-assistant;
>      };
> +    pythonPackages = py.pkgs;

What would be the benefit of exposing all of it?
