From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Sat, 20 Feb 2021 11:50:58 +0000
Message-ID: <110615.rc579646474@nixpkgs.nixlore.dev>
In-Reply-To: <110615.rc579241759@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.rc579241759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r579646474
X-GitHub-Login: betaboon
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

@minijackson suggestion sounds reasonable to me. that would prevent pulling in pipewire into a system when not even being used.
