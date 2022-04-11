From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pomodoro: init at 0.1.0
Date: Mon, 11 Apr 2022 08:09:02 +0000
Message-ID: <167569.rc847054384@nixpkgs.nixlore.dev>
In-Reply-To: <167569.patch.40b6251c318d@nixpkgs.nixlore.dev>
References: <167569@nixpkgs.nixlore.dev> <167569.patch.40b6251c318d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167569#discussion_r847054384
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

What does `-git` mean? Why isn't it just `0.1.0`?
