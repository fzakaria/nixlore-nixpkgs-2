From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-jitsi-exporter: init at 0.2.18
Date: Sat, 13 Mar 2021 00:42:06 +0000
Message-ID: <116037.rc593528729@nixpkgs.nixlore.dev>
In-Reply-To: <116037.patch.52fa5e9612f6@nixpkgs.nixlore.dev>
References: <116037@nixpkgs.nixlore.dev> <116037.patch.52fa5e9612f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116037#discussion_r593528729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/jitsi-exporter.nix b/pkgs/servers/monitoring/prometheus/jitsi-exporter.nix
> @@ -0,0 +1,22 @@
> [...]
> +  vendorSha256 = null;
> +
> +  meta = with lib; {
> +    description = "Export Jitsi Videobridge metrics to Prometheus";
> +    homepage = "https://git.xsfx.dev/prometheus/jitsiexporter";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ petabyteboy ];
> +    platforms = platforms.unix;

```suggestion
```

set by buildGoModule
