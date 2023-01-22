From: "xlambein" <xlambein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Sun, 22 Jan 2023 15:19:25 +0000
Message-ID: <210666.rc1083473473@nixpkgs.nixlore.dev>
In-Reply-To: <210666.rc1082624612@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.rc1082624612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1083473473
X-GitHub-Login: xlambein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,238 @@
> [...]
> +
> +  version = "4.3.0";
> +
> +  checkType = with types;
> +    submodule {
> +      freeformType = settingsFormat.type.nestedTypes.elemType;
> +
> +      options.enabled = mkEnableOption (mdDoc "this activity check");

Yep that's fair.  I'm gonna go ahead and flip the default, I agree it makes the whole interface friendlier.
