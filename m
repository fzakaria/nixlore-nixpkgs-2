From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-agent: 0.36.2 -> 0.37.1
Date: Tue, 10 Oct 2023 17:00:14 +0000
Message-ID: <260225.rc1352984324@nixpkgs.nixlore.dev>
In-Reply-To: <260225.rc1352845392@nixpkgs.nixlore.dev>
References: <260225@nixpkgs.nixlore.dev> <260225.rc1352845392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260225#discussion_r1352984324
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26654,7 +26654,9 @@ with pkgs;
>    grafana = callPackage ../servers/monitoring/grafana { };
>    grafanaPlugins = callPackages ../servers/monitoring/grafana/plugins { };
>  
> -  grafana-agent = callPackage ../servers/monitoring/grafana-agent { };
> +  grafana-agent = callPackage ../servers/monitoring/grafana-agent {
> +    buildGoModule = buildGo121Module;

Whoops, sorry!

Did amend the commit message just now.
Feel free to click the "Resolve conversation" button, if you feel like this change is good enough :)
