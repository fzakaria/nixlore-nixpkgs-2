From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tanka: init at v0.11.1
Date: Thu, 06 Aug 2020 08:26:10 +0000
Message-ID: <94659.rc466233492@nixpkgs.nixlore.dev>
In-Reply-To: <94659.rc465362893@nixpkgs.nixlore.dev>
References: <94659@nixpkgs.nixlore.dev> <94659.rc465362893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94659#discussion_r466233492
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tanka/default.nix b/pkgs/applications/networking/cluster/tanka/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "grafana";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0hp10qgalglsdhh6z6v4azh2hsr89mdrv1g5lssfl5jyink409yd";
> +  };
> +
> +  vendorSha256 = "15x8fqz2d2793ivgxpd9jyr34njzi1xpyxdlfyj1b01n2vr3xg4m";
> +

@mikefaille it should be `main.Version` (capital **V**). You should be able to test that the output from `tk --version` includes 0.11.1
