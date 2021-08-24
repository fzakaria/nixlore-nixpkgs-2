From: "invokes-su" <invokes-su@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-fastly-exporter: init at v6.1.0
Date: Tue, 24 Aug 2021 14:10:06 +0000
Message-ID: <133726.rc694888659@nixpkgs.nixlore.dev>
In-Reply-To: <133726.rc693349863@nixpkgs.nixlore.dev>
References: <133726@nixpkgs.nixlore.dev> <133726.rc693349863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133726#discussion_r694888659
X-GitHub-Login: invokes-su
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20334,6 +20334,7 @@ with pkgs;
>    prometheus-dnsmasq-exporter = callPackage ../servers/monitoring/prometheus/dnsmasq-exporter.nix { };
>    prometheus-dovecot-exporter = callPackage ../servers/monitoring/prometheus/dovecot-exporter.nix { };
>    prometheus-domain-exporter = callPackage ../servers/monitoring/prometheus/domain-exporter.nix { };
> +  prometheus-fastly-exporter = callPackage ../servers/monitoring/prometheus/fastly-exporter.nix { };

Thanks for the review!
I don't think a test is feasible for this since it requires networking access to api.fastly.com and a valid token.
I'll add the module :+1: .
