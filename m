From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Thu, 27 Apr 2023 20:00:28 +0000
Message-ID: <228422.rc1179623078@nixpkgs.nixlore.dev>
In-Reply-To: <228422.rc1179025470@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.rc1179025470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1179623078
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -0,0 +1,154 @@
> [...]
> +            description = lib.mdDoc ''
> +              The name identifying the runner instance towards the Gitea/Forgejo instance.
> +            '';
> +          };
> +
> +          url = mkOption {
> +            type = str;
> +            example = "https://forge.example.com";

I think the current example gives a better impression of what is required.
