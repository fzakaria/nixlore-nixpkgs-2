From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-unifi-exporter: remove
Date: Tue, 07 Jun 2022 00:39:30 +0000
Message-ID: <176036.rc890669768@nixpkgs.nixlore.dev>
In-Reply-To: <176036.rc890484432@nixpkgs.nixlore.dev>
References: <176036@nixpkgs.nixlore.dev> <176036.rc890484432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176036#discussion_r890669768
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1112,6 +1112,7 @@ mapAliases ({
>    prometheus-cups-exporter = throw "outdated and broken by design; removed by developer"; # Added 2021-03-16
>    prometheus-dmarc-exporter = dmarc-metrics-exporter; # added 2022-05-31
>    prometheus-mesos-exporter = throw "prometheus-mesos-exporter is deprecated and archived by upstream"; # Added 2022-04-05
> +  prometheus-unifi-exporter = throw "prometheus-unifi-exporter is deprecated and archived by upstream"; # Added 2022-06-03

Thanks
