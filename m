From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-fronius-exporter: init at 0.10.0
Date: Sun, 17 Nov 2024 17:55:25 +0000
Message-ID: <227865.rc1845549616@nixpkgs.nixlore.dev>
In-Reply-To: <227865.patch.79db54a9929e@nixpkgs.nixlore.dev>
References: <227865@nixpkgs.nixlore.dev> <227865.patch.79db54a9929e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227865#discussion_r1845549616
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/fronius-exporter.nix b/pkgs/servers/monitoring/prometheus/fronius-exporter.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "fronius-exporter";
> +  version = "0.10.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ccremer";
> +    repo = pname;

#277994
