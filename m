From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: shellhub-agent: support more options
Date: Sun, 10 Apr 2022 16:33:26 +0000
Message-ID: <167775.rc846804380@nixpkgs.nixlore.dev>
In-Reply-To: <167775.rc846749745@nixpkgs.nixlore.dev>
References: <167775@nixpkgs.nixlore.dev> <167775.rc846749745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167775#discussion_r846804380
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
> @@ -85,7 +94,6 @@ in {
>          ExecStart = "${cfg.package}/bin/agent";
>        };
>      };
> -
> -    environment.systemPackages = [ cfg.package ];

Not currently.
