From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corectrl: init module
Date: Thu, 10 Jun 2021 04:30:43 +0000
Message-ID: <126439.rc648840864@nixpkgs.nixlore.dev>
In-Reply-To: <126439.patch.9f396c9584dd@nixpkgs.nixlore.dev>
References: <126439@nixpkgs.nixlore.dev> <126439.patch.9f396c9584dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126439#discussion_r648840864
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/corectrl.nix b/nixos/modules/hardware/corectrl.nix
> @@ -0,0 +1,40 @@
> [...]
> +in {
> +
> +  options.programs.corectrl = {
> +    enable = mkEnableOption ''
> +      A tool to overclock amd graphics cards and processors.
> +      Add your user to the corectrl group to run corectrl without it asking for your password
> +    '';
> +

```suggestion
```
