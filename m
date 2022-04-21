From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pomodoro: init at 0.1.0
Date: Thu, 21 Apr 2022 14:01:07 +0000
Message-ID: <167569.rc855219703@nixpkgs.nixlore.dev>
In-Reply-To: <167569.rc847054384@nixpkgs.nixlore.dev>
References: <167569@nixpkgs.nixlore.dev> <167569.rc847054384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167569#discussion_r855219703
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pomodoro/default.nix b/pkgs/applications/misc/pomodoro/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, fetchFromGitHub, rustPlatform }:
> +
> +let
> +  pname = "pomodoro";
> +  version = "0.1.0-git";

Does not compute. It makes even less sense. I opened an issue to add a git tag.
https://github.com/SanderJSA/Pomodoro/issues/1
For example if the dev adds commits but doesn't tag it again what version will that be? To work around this issue we need to use an unstable version. Also since 0.1.0 is the default cargo version number the version in the Cargo.toml is kind of worthless without a git tag.

[the Nix / NixOS matrix room agrees](https://matrix.to/#/!KqkRjyTEzAGRiZFBYT:nixos.org/$wyBbKlhzZk9ZG29a6kpaJUKaNKpurlHVmaZ7l0LHXNY?via=nixos.org&via=matrix.org&via=nixos.dev)
