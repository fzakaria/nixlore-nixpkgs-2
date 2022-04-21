From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pomodoro: init at 0.1.0
Date: Thu, 21 Apr 2022 13:20:37 +0000
Message-ID: <167569.rc855177884@nixpkgs.nixlore.dev>
In-Reply-To: <167569.rc847054384@nixpkgs.nixlore.dev>
References: <167569@nixpkgs.nixlore.dev> <167569.rc847054384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167569#discussion_r855177884
X-GitHub-Login: wamserma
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

i added "-git" because it was never tagged as a release.
