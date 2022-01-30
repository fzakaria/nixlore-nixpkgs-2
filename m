From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus.exporters.smartctl: fixes
Date: Sun, 30 Jan 2022 03:30:47 +0000
Message-ID: <156998.rc795120704@nixpkgs.nixlore.dev>
In-Reply-To: <156998.rc795118850@nixpkgs.nixlore.dev>
References: <156998@nixpkgs.nixlore.dev> <156998.rc795118850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156998#discussion_r795120704
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix b/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
> @@ -41,13 +42,23 @@ in {
>    serviceOpts = {
>      serviceConfig = {
>        AmbientCapabilities = [
> +        "CAP_RAW_SYSIO"
>          "CAP_SYS_ADMIN"
>        ];
>        CapabilityBoundingSet = [
> +        "CAP_RAW_SYSIO"

Did you review this PR before merging it? :smile:
