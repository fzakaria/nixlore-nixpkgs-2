From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add rtl_433 Prometheus exporter
Date: Fri, 28 Aug 2020 00:51:43 +0000
Message-ID: <96511.rc478771586@nixpkgs.nixlore.dev>
In-Reply-To: <96511.patch.af28dac3ac66@nixpkgs.nixlore.dev>
References: <96511@nixpkgs.nixlore.dev> <96511.patch.af28dac3ac66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96511#discussion_r478771586
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix b/pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix
> @@ -0,0 +1,25 @@
> [...]
> +  vendorSha256 = "03mnmzq72844hzyw7iq5g4gm1ihpqkg4i9dgj2yln1ghwk843hq6";
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Prometheus time-series DB exporter for rtl_433 433MHz radio packet decoder";
> +    homepage = "https://github.com/mhansen/rtl_433_prometheus";
> +    license = licenses.mit;

maintainers? If you're not already in the list, please add yourself (in a separate commit).
