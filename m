From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drone-runner-exec: init at unstable-2020-04-19
Date: Wed, 03 Mar 2021 17:17:30 +0000
Message-ID: <115003.rc586617806@nixpkgs.nixlore.dev>
In-Reply-To: <115003.patch.829b8efb0577@nixpkgs.nixlore.dev>
References: <115003@nixpkgs.nixlore.dev> <115003.patch.829b8efb0577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115003#discussion_r586617806
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/drone-runner-exec/default.nix b/pkgs/development/tools/continuous-integration/drone-runner-exec/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, stdenv
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {
> +  pname = "drone-runner-exec";
> +  version = "2020-04-19";

They had a beta a few months earlier than this but since it was just a beta instead of a stable released I just tested latest revision instead. I did not experience any issues with that.
