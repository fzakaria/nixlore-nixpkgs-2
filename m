From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Sat, 30 Jan 2021 08:56:32 +0000
Message-ID: <110615.rc567220054@nixpkgs.nixlore.dev>
In-Reply-To: <110615.patch.0fd29f6ce02e@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.patch.0fd29f6ce02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r567220054
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -46,32 +98,112 @@ in {
> [...]
> +        default = "${cfg.package}/bin/pipewire-media-session";
> +        example = literalExample ''"\$\{pipewire\}/bin/pipewire-media-session"'';
>          description = ''
>            Path to the pipewire session manager executable.
>          '';
>        };
> 
> -      sessionManagerArguments = mkOption {

where did sessionManagerArguments go? is there a new way to pass arguments to the session manager invocation?
