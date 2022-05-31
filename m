From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] prometheus-dmarc-exporter: don't use poetry2nix
Date: Tue, 31 May 2022 23:18:14 +0000
Message-ID: <174804.rc886199485@nixpkgs.nixlore.dev>
In-Reply-To: <174804.patch.d88f9f6a3be6@nixpkgs.nixlore.dev>
References: <174804@nixpkgs.nixlore.dev> <174804.patch.d88f9f6a3be6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174804#discussion_r886199485
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2454,6 +2458,8 @@ in {
>  
>    dlx = callPackage ../development/python-modules/dlx { };
>  
> +  dmarc-metrics-exporter = callPackage ../development/python-modules/dmarc-metrics-exporter { };

```suggestion
  dmarc-metrics-exporter = callPackage ../servers/monitoring/prometheus/dmarc-metrics-exporter { };
```
