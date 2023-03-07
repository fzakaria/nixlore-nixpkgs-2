From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netdata: bring RFC42 to health configuration
Date: Tue, 07 Mar 2023 21:34:20 +0000
Message-ID: <220047.rc1128619133@nixpkgs.nixlore.dev>
In-Reply-To: <220047.patch.9f010a64b734@nixpkgs.nixlore.dev>
References: <220047@nixpkgs.nixlore.dev> <220047.patch.9f010a64b734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220047#discussion_r1128619133
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -169,18 +237,171 @@ in {
>            See: <https://learn.netdata.cloud/docs/agent/anonymous-statistics>
>          '';
>        };
> +
> +      health = lib.mkOption {
> +        description = "The health.d configuration, see https://learn.netdata.cloud/docs/agent/health/reference#entity-format";

```suggestion
        description = lib.mdDoc "The health.d configuration, see https://learn.netdata.cloud/docs/agent/health/reference#entity-format";
```
and etc
