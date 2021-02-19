From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Fri, 19 Feb 2021 19:38:21 +0000
Message-ID: <110615.rc579430804@nixpkgs.nixlore.dev>
In-Reply-To: <110615.rc579241759@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.rc579241759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r579430804
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix b/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix
> @@ -0,0 +1,340 @@
> [...]
> +  };
> +
> +  ###### interface
> +  options = {
> +    services.pipewire.media-session = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = true;

I'm open to better suggestions / instructions. The idea was that since pipewire-media-session is currently the only packaged session manager it has to be enabled by default. Of course it is not relevant when pipewire itself is not enabled.
