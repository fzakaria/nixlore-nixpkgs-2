From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Mon, 05 Sep 2022 13:17:46 +0000
Message-ID: <189807.rc962899873@nixpkgs.nixlore.dev>
In-Reply-To: <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r962899873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  dist = stdenv.mkDerivation rec {
> +    pname = "uptime-kuma-dist";
> +    version = "1.17.1";
> +
> +    src = fetchurl {
> +      url =
> +        "https://github.com/louislam/uptime-kuma/releases/download/${version}/dist.tar.gz";

```suggestion
      url = "https://github.com/louislam/uptime-kuma/releases/download/${version}/dist.tar.gz";
```
