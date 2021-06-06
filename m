From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-script-exporter: init at 1.2.0
Date: Sun, 06 Jun 2021 15:32:30 +0000
Message-ID: <125573.rc646148962@nixpkgs.nixlore.dev>
In-Reply-To: <125573.patch.d83bd16a2eab@nixpkgs.nixlore.dev>
References: <125573@nixpkgs.nixlore.dev> <125573.patch.d83bd16a2eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125573#discussion_r646148962
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/script-exporter.nix b/pkgs/servers/monitoring/prometheus/script-exporter.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  vendorSha256 = "Hs1SNpC+t1OCcoF3FBgpVGkhR97ulq6zYhi8BQlgfVc=";
> +
> +  passthru.tests = { inherit (nixosTests.prometheus-exporters) script; };
> +
> +  meta = with lib; {
> +    description = "Shell script prometheus exporter ";

nit: bonus trailing space
