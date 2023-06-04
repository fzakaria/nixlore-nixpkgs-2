From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-junos-czerwonk-exporter: init at 0.10.1 + module
Date: Sun, 04 Jun 2023 10:57:21 +0000
Message-ID: <235433.rc1216551217@nixpkgs.nixlore.dev>
In-Reply-To: <235433.rc1216533092@nixpkgs.nixlore.dev>
References: <235433@nixpkgs.nixlore.dev> <235433.rc1216533092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235433#discussion_r1216551217
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/junos-exporter.nix b/pkgs/servers/monitoring/prometheus/junos-exporter.nix
> @@ -0,0 +1,23 @@
> [...]
> +  vendorSha256 = "sha256-IV0FZb1rjOMLf+vkzz/ZxUBMFD8VRDS51Wdud/yz32E=";
> +
> +  meta = with lib; {
> +    description = "Exporter for metrics from devices running JunOS";
> +    homepage = "https://github.com/czerwonk/junos_exporter";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ netali ];
> +    platforms = platforms.unix;

Whoops, thats a copy-paste remnant, I will remove this when I rename the package.
