From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Fri, 19 Feb 2021 14:52:22 +0000
Message-ID: <110615.rc579241759@nixpkgs.nixlore.dev>
In-Reply-To: <110615.patch.3d6968828932@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.patch.3d6968828932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r579241759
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

@jansol this seems like a bad idea. i just ran into a problem when building a system and pipewire being pulled in due to this
