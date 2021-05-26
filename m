From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Wed, 26 May 2021 00:00:41 +0000
Message-ID: <123426.rc639311574@nixpkgs.nixlore.dev>
In-Reply-To: <123426.patch.dd54ac56484f@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev> <123426.patch.dd54ac56484f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#discussion_r639311574
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane_extra_backends/brscan5.nix b/nixos/modules/services/hardware/sane_extra_backends/brscan5.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +      model = mkOption {
> +        type = types.str;
> +        description = ''
> +          The model of the network device.
> +        '';
> +
> +        example = literalExample "MFC-7860DW";

Might be a good idea to change the example to a compatible brscan5 model.
