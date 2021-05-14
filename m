From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-kea-exporter: init at 0.4.1
Date: Fri, 14 May 2021 10:28:43 +0000
Message-ID: <91663.rc632436680@nixpkgs.nixlore.dev>
In-Reply-To: <91663.patch.dd7e1834ca45@nixpkgs.nixlore.dev>
References: <91663@nixpkgs.nixlore.dev> <91663.patch.dd7e1834ca45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91663#discussion_r632436680
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/kea-exporter.nix b/pkgs/servers/monitoring/prometheus/kea-exporter.nix
> @@ -0,0 +1,33 @@
> +{ lib, python3Packages }:

```suggestion
{ lib, python3Packages, nixosTests }:
```
