From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-knot-exporter: 2021-08-21 -> 3.3.1; python310Packages.libknot: init at 3.3.1
Date: Sat, 07 Oct 2023 23:20:05 +0000
Message-ID: <258047.rc1349586755@nixpkgs.nixlore.dev>
In-Reply-To: <258047.patch.46b989f924f4@nixpkgs.nixlore.dev>
References: <258047@nixpkgs.nixlore.dev> <258047.patch.46b989f924f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258047#discussion_r1349586755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/knot-exporter.nix b/pkgs/servers/monitoring/prometheus/knot-exporter.nix
> @@ -1,39 +1,41 @@
> [...]
>  
>    passthru.tests = { inherit (nixosTests.prometheus-exporters) knot; };
>  
>    meta = with lib; {
> -    homepage = "https://github.com/ghedo/knot_exporter";
> -    description = " Prometheus exporter for Knot DNS";
> +    description = "Prometheus exporter for Knot DNS";
> +    homepage = "https://pypi.org/project/knot-exporter/";

```suggestion
    homepage = "https://gitlab.nic.cz/knot/knot-dns/-/tree/master/python/knot_exporter";
```
