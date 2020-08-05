From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the permissions for the datadog-agent need to be modifiable
Date: Wed, 05 Aug 2020 21:11:05 +0000
Message-ID: <91649.rc466006298@nixpkgs.nixlore.dev>
In-Reply-To: <91649.rc446668952@nixpkgs.nixlore.dev>
References: <91649@nixpkgs.nixlore.dev> <91649.rc446668952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91649#discussion_r466006298
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
> @@ -201,6 +201,16 @@ in {
>            excluded_interfaces = [ "lo" "lo0" ]; } ];
>        };
>      };
> +
> +    permissions = mkOption {

how about adding the `datadog` group as member to the `gvfs` group?
