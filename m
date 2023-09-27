From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prometheus ipsec exporter
Date: Wed, 27 Sep 2023 15:44:13 +0000
Message-ID: <206694.rc1338815172@nixpkgs.nixlore.dev>
In-Reply-To: <206694.patch.fd8ab451c017@nixpkgs.nixlore.dev>
References: <206694@nixpkgs.nixlore.dev> <206694.patch.fd8ab451c017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206694#discussion_r1338815172
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/ipsec-exporter.nix b/pkgs/servers/monitoring/prometheus/ipsec-exporter.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  passthru.tests = { inherit (nixosTests.prometheus-exporters) ipsec; };
> +
> +  meta = with lib; {
> +    description = "Prometheus exporter for IPsec metrics.";
> +    homepage = "https://github.com/dennisstritzke/ipsec_exporter";
> +    changelog = "https://github.com/dennisstritzke/ipsec_exporter/blob/master/CHANGELOG.md";

no new packages without a maintainer.
