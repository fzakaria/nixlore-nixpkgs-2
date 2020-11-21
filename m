From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet-sd: init at 0.0.3
Date: Sat, 21 Nov 2020 15:14:49 +0000
Message-ID: <104500.rc528206884@nixpkgs.nixlore.dev>
In-Reply-To: <104500.patch.2bfa21205afc@nixpkgs.nixlore.dev>
References: <104500@nixpkgs.nixlore.dev> <104500.patch.2bfa21205afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104500#discussion_r528206884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/packet-sd/default.nix b/pkgs/development/tools/packet-sd/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  subPackages = [ "." ];
> +
> +  meta = with lib; {
> +    description = "Prometheus service discovery for Packet.";
> +    homepage = "https://github.com/packethost/prometheus-packet-sd";
> +    license = licenses.asl20;
> +    platforms = platforms.linux;

Please add yourself as a maintainer.
