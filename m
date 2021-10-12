From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] connect-tunnel: init at 12.41.01005
Date: Tue, 12 Oct 2021 17:46:24 +0000
Message-ID: <141373.rc727363026@nixpkgs.nixlore.dev>
In-Reply-To: <141373.patch.491cd5487207@nixpkgs.nixlore.dev>
References: <141373@nixpkgs.nixlore.dev> <141373.patch.491cd5487207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141373#discussion_r727363026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/connect-tunnel/default.nix b/pkgs/applications/networking/connect-tunnel/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +      url = "https://software.sonicwall.com/CT-NX-VPN%20Clients/CT-${altVersion}/ConnectTunnel_Linux64-${version}.tar";
> +      sha256 = "3bf7c1cd7cc594ace2475a02454d2ab9926ffaf84fecc846ba6355c94c7a4e42";
> +    };
> +    "i686-linux" = fetchurl {
> +      url = "https://software.sonicwall.com/CT-NX-VPN%20Clients/CT-${altVersion}/ConnectTunnel_Linux-{version}.tar";
> +      sha256 = "2d0aa727b7cb141afb44b8c4470525287709d063b9dd0667ef8f85e92c983796";
> +    };
> +  }.${stdenv.system};

misssing an or throw "unsupported system"
