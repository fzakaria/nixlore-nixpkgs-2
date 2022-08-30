From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.prometheus.exporters.ipmi: new module along with underlying ipmi_exporter package
Date: Tue, 30 Aug 2022 19:59:26 +0000
Message-ID: <188754.rc958877340@nixpkgs.nixlore.dev>
In-Reply-To: <188754.patch.ca1690c2edff@nixpkgs.nixlore.dev>
References: <188754@nixpkgs.nixlore.dev> <188754.patch.ca1690c2edff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188754#discussion_r958877340
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/ipmi-exporter.nix b/pkgs/servers/monitoring/prometheus/ipmi-exporter.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "An IPMI exporter for Prometheus";
> +    homepage = "https://github.com/prometheus-community/ipmi_exporter";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ snaar ];
> +    platforms = platforms.unix;

It's the default.
```suggestion
```
