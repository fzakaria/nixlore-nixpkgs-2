From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana-agent: ensure defaults are merged
Date: Fri, 29 Jul 2022 06:08:57 +0000
Message-ID: <183269.rc932898669@nixpkgs.nixlore.dev>
In-Reply-To: <183269.rc932485802@nixpkgs.nixlore.dev>
References: <183269@nixpkgs.nixlore.dev> <183269.rc932485802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183269#discussion_r932898669
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-agent.nix b/nixos/modules/services/monitoring/grafana-agent.nix
> @@ -48,19 +48,7 @@ in
> [...]
> -          agent.enabled = true;
> -          agent.scrape_integration = true;
> -          node_exporter.enabled = true;
> -          replace_instance_label = true;
> -        };
> -      };
> -
> +      default = { };

With `defaultText`. I'll update the PR.
