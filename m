From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Mon, 25 Oct 2021 23:54:32 +0000
Message-ID: <139948.rc736045666@nixpkgs.nixlore.dev>
In-Reply-To: <139948.patch.867000fbcee0@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.patch.867000fbcee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r736045666
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jibri/default.nix b/nixos/modules/services/networking/jibri/default.nix
> @@ -0,0 +1,415 @@
> [...]
> +      extraModprobeConfig = ''
> +        options snd-aloop enable=1,1,1,1,1,1,1,1
> +      '';
> +      kernelModules = [ "snd-aloop" ];
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ ];

add maintainer
