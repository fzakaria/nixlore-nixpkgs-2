From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-junos-exporter: init at 0.9.10
Date: Sun, 05 Dec 2021 05:10:10 +0000
Message-ID: <135893.rc762511613@nixpkgs.nixlore.dev>
In-Reply-To: <135893.patch.4fe8088d2613@nixpkgs.nixlore.dev>
References: <135893@nixpkgs.nixlore.dev> <135893.patch.4fe8088d2613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135893#discussion_r762511613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/junos-exporter.nix b/pkgs/servers/monitoring/prometheus/junos-exporter.nix
> @@ -0,0 +1,25 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Exporter for metrics from devices running JunOS (via SSH)";
> +    homepage = "https://github.com/czerwonk/junos_exporter";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ arezvov ];
> +    platforms = platforms.unix;

```suggestion
```
This is the default which should not be repeated.
