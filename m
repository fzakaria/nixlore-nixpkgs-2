From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Mon, 15 Aug 2022 05:30:40 +0000
Message-ID: <129753.rc945433945@nixpkgs.nixlore.dev>
In-Reply-To: <129753.patch.613ac8e2bd26@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev> <129753.patch.613ac8e2bd26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#discussion_r945433945
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/sachet.nix b/pkgs/servers/monitoring/prometheus/sachet.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-zcFViE1/B+wrkxZ3YIyfy2IBbxLvXOf8iK/6eqZb1ZQ=";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  meta = with lib; {
> +    description = "Sachet is an SMS alerting tool for the Prometheus Alertmanager.";

Don't include a period, and don't repeat the name of the package -- see [the manual](https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes).
