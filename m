From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Sat, 06 May 2023 14:04:51 +0000
Message-ID: <228422.rc1186702203@nixpkgs.nixlore.dev>
In-Reply-To: <228422.rc1186701553@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.rc1186701553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1186702203
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -0,0 +1,211 @@
> [...]
> +              [
> +                # provide a debian base with nodejs for actions
> +                "debian-latest:docker://18-bullseye"
> +                # fake the ubuntu name, because node provides no ubuntu builds
> +                "ubuntu-latest:docker://18-bullseye"
> +                # provide native execution on the host
> +                #"native:host"
> +              ]

Fixed, thanks!
