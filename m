From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmagent: init at 1.82.0
Date: Sun, 09 Oct 2022 10:55:00 +0000
Message-ID: <195205.rc990772545@nixpkgs.nixlore.dev>
In-Reply-To: <195205.patch.28d2fcc400c2@nixpkgs.nixlore.dev>
References: <195205@nixpkgs.nixlore.dev> <195205.patch.28d2fcc400c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195205#discussion_r990772545
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/vmagent/default.nix b/pkgs/servers/monitoring/vmagent/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  ldflags = [ "-s" "-w" "-X github.com/VictoriaMetrics/VictoriaMetrics/lib/buildinfo.Version=${version}" ];
> +
> +  vendorSha256 = null;
> +
> +  subPackages = [ "app/vmagent" ];
> +

```suggestion

```
