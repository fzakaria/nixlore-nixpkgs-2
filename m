From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Mon, 15 Aug 2022 02:55:14 +0000
Message-ID: <129753.rc945395419@nixpkgs.nixlore.dev>
In-Reply-To: <129753.patch.3ade72d0ef66@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev> <129753.patch.3ade72d0ef66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#discussion_r945395419
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -61,6 +61,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [HBase cluster](https://hbase.apache.org/), a distributed, scalable, big data store. Available as [services.hadoop.hbase](options.html#opt-services.hadoop.hbase.enable).
>  
> +- [sachet](https://github.com/messagebird/sachet/), an SMS alerting tool for the Prometheus Alertmanager. Available as [services.prometheus.sachet](#opt-services.prometheus.sachet.enable).

Upstream uses `Sachet`, with a capital `S`; see the README.
