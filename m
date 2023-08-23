From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hddfancontrol: init at 1.5.1 (plus nixos module)
Date: Wed, 23 Aug 2023 17:33:22 +0000
Message-ID: <239801.rc1303338900@nixpkgs.nixlore.dev>
In-Reply-To: <239801.rc1303324981@nixpkgs.nixlore.dev>
References: <239801@nixpkgs.nixlore.dev> <239801.rc1303324981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239801#discussion_r1303338900
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
> @@ -0,0 +1,67 @@
> [...]
> +  cfg = config.services.hddfancontrol;
> +  types = lib.types;
> +in
> +
> +{
> +  options = {
> +
> +    services.hddfancontrol.enable = lib.mkEnableOption "hddfancontrol daemon";

ooh missed this - and I'm sorry I did not see your comments before I clicked merge.  I'll open another PR with these tweaks.
