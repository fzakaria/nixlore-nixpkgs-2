From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-alertmanager: 0.21.0 -> 0.23.0
Date: Wed, 09 Feb 2022 14:12:55 +0000
Message-ID: <156640.rc802703042@nixpkgs.nixlore.dev>
In-Reply-To: <156640.rc795581011@nixpkgs.nixlore.dev>
References: <156640@nixpkgs.nixlore.dev> <156640.rc795581011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156640#discussion_r802703042
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/alertmanager.nix b/pkgs/servers/monitoring/prometheus/alertmanager.nix
> @@ -1,33 +1,28 @@
> [...]
> -  ldflags = let t = "${goPackagePath}/vendor/github.com/prometheus/common/version"; in [
> -    "-X ${t}.Version=${version}"
> -    "-X ${t}.Revision=${src.rev}"
> -    "-X ${t}.Branch=unknown"
> -    "-X ${t}.BuildUser=nix@nixpkgs"
> -    "-X ${t}.BuildDate=unknown"
> -    "-X ${t}.GoVersion=${lib.getVersion go}"
> -  ];

Yeah, forgot about adding this again. Fixed. Thanks!
