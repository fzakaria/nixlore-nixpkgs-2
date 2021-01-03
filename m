From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-mpd-exporter: init at 0.1.0
Date: Sun, 03 Jan 2021 21:43:27 +0000
Message-ID: <108342.rc551057936@nixpkgs.nixlore.dev>
In-Reply-To: <108342.patch.1402c588cb66@nixpkgs.nixlore.dev>
References: <108342@nixpkgs.nixlore.dev> <108342.patch.1402c588cb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108342#discussion_r551057936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/mpd-exporter.nix b/pkgs/servers/monitoring/prometheus/mpd-exporter.nix
> @@ -0,0 +1,30 @@
> [...]
> +, fetchgit
> +, pkg-config
> +, openssl
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "prometheus-mpd-exporter";
> +  version = "v0.1.0";

```suggestion
  version = "0.1.0";
```
