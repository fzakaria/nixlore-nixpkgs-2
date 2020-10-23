From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add rtl_433 Prometheus exporter
Date: Fri, 23 Oct 2020 18:35:51 +0000
Message-ID: <96511.rc511070930@nixpkgs.nixlore.dev>
In-Reply-To: <96511.rc510047973@nixpkgs.nixlore.dev>
References: <96511@nixpkgs.nixlore.dev> <96511.rc510047973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96511#discussion_r511070930
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix b/pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mhansen";
> +    repo = "rtl_433_prometheus";
> +    rev = "v${version}";
> +    sha256 = "1998gvfa5310bxhi6kfv8bn99369dxph3pwrpp335997b25lc2w2";
> +  };
> +
> +  postPatch = "substituteInPlace rtl_433_prometheus.go --replace /bin/bash ${pkgs.bash}/bin/bash";

Applied.
