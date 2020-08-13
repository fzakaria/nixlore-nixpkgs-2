From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switcheroo-control: init at 2.3
Date: Thu, 13 Aug 2020 21:38:55 +0000
Message-ID: <95337.rc470264037@nixpkgs.nixlore.dev>
In-Reply-To: <95337.patch.f5f9a069d9d9@nixpkgs.nixlore.dev>
References: <95337@nixpkgs.nixlore.dev> <95337.patch.f5f9a069d9d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95337#discussion_r470264037
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/switcheroo-control.nix b/nixos/modules/hardware/video/switcheroo-control.nix
> @@ -0,0 +1,15 @@
> [...]
> +    enable = mkEnableOption "switcheroo-control, a D-Bus service to check the availability of dual-GPU";
> +  };
> +  config = {
> +    services.dbus.packages = pkg;
> +    environment.systemPackages = pkg;
> +    systemd.packages = pkg;
> +  };
> +}

Here too.
