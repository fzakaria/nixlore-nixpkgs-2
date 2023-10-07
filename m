From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Sat, 07 Oct 2023 10:45:41 +0000
Message-ID: <258558.rc1349503373@nixpkgs.nixlore.dev>
In-Reply-To: <258558.rc1348749316@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.rc1348749316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1349503373
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,214 @@
> [...]
> +      type = types.bool;
> +      default = true;
> +      description = lib.mdDoc "Encrypt the server metadata (strongly recommended).";
> +    };
> +
> +    passphraseCommand = mkOption {
> +      type = types.str;
> +      default = "";

Yes, the application treats the empty string on most options as "option is absent". Anyway, I've removed a bunch of options that I think are not so useful.
