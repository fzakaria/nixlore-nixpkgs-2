From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-unifi-exporter: remove
Date: Mon, 06 Jun 2022 19:36:28 +0000
Message-ID: <176036.rc890484432@nixpkgs.nixlore.dev>
In-Reply-To: <176036.patch.826bef9b514b@nixpkgs.nixlore.dev>
References: <176036@nixpkgs.nixlore.dev> <176036.patch.826bef9b514b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176036#discussion_r890484432
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1112,6 +1112,7 @@ mapAliases ({
>    prometheus-cups-exporter = throw "outdated and broken by design; removed by developer"; # Added 2021-03-16
>    prometheus-dmarc-exporter = dmarc-metrics-exporter; # added 2022-05-31
>    prometheus-mesos-exporter = throw "prometheus-mesos-exporter is deprecated and archived by upstream"; # Added 2022-04-05
> +  prometheus-unifi-exporter = throw "prometheus-unifi-exporter is deprecated and archived by upstream"; # Added 2022-06-03

```suggestion
  prometheus-unifi-exporter = throw "prometheus-unifi-exporter is deprecated and archived by upstream, use unifi-poller instead"; # Added 2022-06-03
```
