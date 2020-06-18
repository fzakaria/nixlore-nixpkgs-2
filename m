From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Thu, 18 Jun 2020 05:21:37 +0000
Message-ID: <90706.rc441974386@nixpkgs.nixlore.dev>
In-Reply-To: <90706.patch.ca4ca3c2f2f7@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.patch.ca4ca3c2f2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r441974386
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/default.nix b/pkgs/development/libraries/libprom/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "libprom";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "digitalocean";
> +    repo = "prometheus-client-c";
> +    sha256 = "0g69s24xwrv5974acshrhnp6i8rpby8c6bhz15m3d8kpgjw3cm8f";

Very minor nit (reordering to how most other packages organize this):
```suggestion
    owner = "digitalocean";
    repo = "prometheus-client-c";
    rev = "v${version}";
    sha256 = "0g69s24xwrv5974acshrhnp6i8rpby8c6bhz15m3d8kpgjw3cm8f";
```
