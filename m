From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-mpd-exporter: init at 0.1.0
Date: Sun, 10 Jan 2021 12:10:40 +0000
Message-ID: <108342.rc554558310@nixpkgs.nixlore.dev>
In-Reply-To: <108342.patch.1402c588cb66@nixpkgs.nixlore.dev>
References: <108342@nixpkgs.nixlore.dev> <108342.patch.1402c588cb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108342#discussion_r554558310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/mpd-exporter.nix b/pkgs/servers/monitoring/prometheus/mpd-exporter.nix
> @@ -0,0 +1,30 @@
> [...]
> +    url = "https://git.beyermatthi.as/prometheus-mpd-exporter";
> +    rev = "$v{version}";
> +    sha256 = "0nizmz29b64cywamfhfwwjbsfb3n9nb2dndl35li9z4v67lb5khi";
> +  };
> +
> +  cargoSha256 = "0snrfcjawla9ra40x22w5zrr8xnsyhlyj21di8gp5wzf0yj1a9n1";
> +
> +  nativeBuildInputs = [ pkg-config openssl ];

if it links against openssl it need to go to buildInputs.
