From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-mpd-exporter: init at 0.1.0
Date: Sun, 10 Jan 2021 12:10:23 +0000
Message-ID: <108342.rc554558287@nixpkgs.nixlore.dev>
In-Reply-To: <108342.patch.1402c588cb66@nixpkgs.nixlore.dev>
References: <108342@nixpkgs.nixlore.dev> <108342.patch.1402c588cb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108342#discussion_r554558287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/mpd-exporter.nix b/pkgs/servers/monitoring/prometheus/mpd-exporter.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Export mpd metrics to prometheus";
> +    homepage = "https://git.beyermatthi.as/prometheus-mpd-exporter";
> +    license = with licenses; [ gpl2.0 ];
> +    maintainers = with maintainers; [ matthiasbeyer ];
> +  };
> +}
> +

Please remove the extra 2 new lines.
