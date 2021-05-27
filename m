From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: init
Date: Thu, 27 May 2021 13:29:44 +0000
Message-ID: <123432.rc640624695@nixpkgs.nixlore.dev>
In-Reply-To: <123432.r670158197@nixpkgs.nixlore.dev>
References: <123432@nixpkgs.nixlore.dev> <123432.r670158197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123432#discussion_r640624695
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -0,0 +1,95 @@
> [...]
> +      }));
> +
> +      default = { };
> +    };
> +  };
> +
> +  config = {
> +    systemd.services =

Is [this](https://github.com/cloudflare/cloudflared/blob/d6d65d183b5d215e9c383e1e3d5d0f8a6b21267e/cmd/cloudflared/linux_service.go#L54-L94) the basis for the unit?

Would there be any value in adding a `target` unit?
