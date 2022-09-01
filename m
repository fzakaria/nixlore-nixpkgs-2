From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: init module
Date: Thu, 01 Sep 2022 13:09:29 +0000
Message-ID: <189269.rc960634654@nixpkgs.nixlore.dev>
In-Reply-To: <189269.patch.bbf5ba11b488@nixpkgs.nixlore.dev>
References: <189269@nixpkgs.nixlore.dev> <189269.patch.bbf5ba11b488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189269#discussion_r960634654
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -0,0 +1,54 @@
> [...]
> +  cfg = config.services.ntfy-sh;
> +
> +  settingsFormat = pkgs.formats.yaml { };
> +in
> +
> +{
> +  options.services.ntfy-sh = {
> +    enable = mkEnableOption "[ntfy-sh](https://ntfy.sh), a push notification service";

I do not know if `mkEnableOption` pass this to `lib.mdDoc`, maybe @pennae do know better than me about this?
