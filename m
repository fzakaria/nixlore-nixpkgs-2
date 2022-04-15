From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Fri, 15 Apr 2022 13:56:01 +0000
Message-ID: <168787.rc851283886@nixpkgs.nixlore.dev>
In-Reply-To: <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev> <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#discussion_r851283886
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +, i2c-tools
> +, opensc
> +
> +# Suggested
> +, withSuggested ? false # Install (most) suggested tools
> +, hplip
> +, sane-backends
> +, pnputils ? null # pnputils (lspnp) isn't current in nixpkgs and appears to be poorly maintained

Note that pnputils is not available in nixpkgs and appears to have been removed from debian I think it was - for being poorly maintained
