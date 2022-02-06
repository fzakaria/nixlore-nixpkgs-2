From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sun, 06 Feb 2022 20:57:11 +0000
Message-ID: <143134.rc800232171@nixpkgs.nixlore.dev>
In-Reply-To: <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r800232171
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -0,0 +1,335 @@
> [...]
> +    #UMask = "0066";
> +  };
> +
> +in
> +{
> +  options.services.kanidm = {
> +    enable = lib.mkEnableOption "the kanidm server";
> +    enablePam = lib.mkEnableOption "the pam and nsswitch integration of kanidm";

```suggestion
    enablePam = lib.mkEnableOption "the Kanidm client for for PAM and NSS integration.";
```
