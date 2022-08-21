From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Sun, 21 Aug 2022 22:39:22 +0000
Message-ID: <168787.rc950909381@nixpkgs.nixlore.dev>
In-Reply-To: <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev> <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#discussion_r950909381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +, i2c-tools
> +, opensc
> +
> +# Suggested
> +, withSuggested ? false # Install (most) suggested tools
> +, hplip
> +, sane-backends
> +, pnputils ? null # pnputils (lspnp) isn't currently in nixpkgs and appears to be poorly maintained

```suggestion
# , pnputils # pnputils (lspnp) isn't currently in nixpkgs and appears to be poorly maintained
```
