From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Thu, 12 May 2022 12:51:23 +0000
Message-ID: <158793.rc871341332@nixpkgs.nixlore.dev>
In-Reply-To: <158793@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r871341332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -0,0 +1,66 @@
> [...]
> +      after = [ "local-fs.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${cfg.package}/bin/keyd";
> +      };
> +    };
> +  };
> +}

Missing final new line
