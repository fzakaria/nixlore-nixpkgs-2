From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitch-cli: init at 1.1.19
Date: Fri, 16 Jun 2023 22:05:16 +0000
Message-ID: <238152.rc1232832570@nixpkgs.nixlore.dev>
In-Reply-To: <238152.rc1232823551@nixpkgs.nixlore.dev>
References: <238152@nixpkgs.nixlore.dev> <238152.rc1232823551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238152#discussion_r1232832570
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/twitch-cli/default.nix b/pkgs/development/tools/twitch-cli/default.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {
> +  pname = "twitch";

When you type twitch -h you get the help/documentation: `Use "twitch [command] --help" for more information about a command.`. So i named it twitch on purpose.
