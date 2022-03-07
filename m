From: "mvisonneau" <mvisonneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-gitlab-ci-pipelines-exporter: 0.4.9 -> 0.5.3
Date: Mon, 07 Mar 2022 15:10:02 +0000
Message-ID: <163133.rc820798741@nixpkgs.nixlore.dev>
In-Reply-To: <163133.rc820794583@nixpkgs.nixlore.dev>
References: <163133@nixpkgs.nixlore.dev> <163133.rc820794583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163133#discussion_r820798741
X-GitHub-Login: mvisonneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix b/pkgs/servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix
> @@ -2,23 +2,29 @@
> [...]
> +  vendorSha256 = "UszZaxql5sO4DSDVD/UIjeeDojCQEPF+ATL7O9MaTG8=";
>    doCheck = true;
>  
>    meta = with lib; {
>      description = "Prometheus / OpenMetrics exporter for GitLab CI pipelines insights";
>      homepage = "https://github.com/mvisonneau/gitlab-ci-pipelines-exporter";
>      license = licenses.asl20;
> +    platforms = platforms.unix ++ platforms.darwin;

oh, very good to know thanks!
