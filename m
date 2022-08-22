From: "jqqqqqqqqqq" <jqqqqqqqqqq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-v2ray-exporter: init at 0.6.0
Date: Mon, 22 Aug 2022 07:28:28 +0000
Message-ID: <156813.rc951100001@nixpkgs.nixlore.dev>
In-Reply-To: <156813.rc946779214@nixpkgs.nixlore.dev>
References: <156813@nixpkgs.nixlore.dev> <156813.rc946779214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156813#discussion_r951100001
X-GitHub-Login: jqqqqqqqqqq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/v2ray-exporter.nix b/pkgs/servers/monitoring/prometheus/v2ray-exporter.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "v2ray-exporter";
> +  version = "0.6.0";
> +
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "wi1dcard";
> +    repo = "v2ray-exporter";
> +    sha256 = "12mzng3cw24fyyh8zjfi26gh853k5blzg3zbxcccnv5lryh2r0yi";

fixed
