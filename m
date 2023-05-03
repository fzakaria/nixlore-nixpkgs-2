From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 3.7.0 -> 3.8.0
Date: Wed, 03 May 2023 08:06:24 +0000
Message-ID: <229521.rc1183364211@nixpkgs.nixlore.dev>
In-Reply-To: <229521.rc1182949756@nixpkgs.nixlore.dev>
References: <229521@nixpkgs.nixlore.dev> <229521.rc1182949756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229521#discussion_r1183364211
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/buildbot/update.sh b/pkgs/development/tools/continuous-integration/buildbot/update.sh
> @@ -2,11 +2,11 @@
> [...]
> +nix-update buildbot
> +nix-update --version=skip buildbot-worker
> +nix-update --version=skip buildbot-plugins.buildbot-pkg
> +nix-update --version=skip buildbot-plugins.www
> +nix-update --version=skip buildbot-plugins.console-view
> +nix-update --version=skip buildbot-plugins.waterfall-view
> +nix-update --version=skip buildbot-plugins.grid-view
> +nix-update --version=skip buildbot-plugins.wsgi-dashboards

See below.
