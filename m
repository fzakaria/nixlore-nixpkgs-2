From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corectrl: init module
Date: Thu, 10 Jun 2021 17:25:07 +0000
Message-ID: <126439.rc649383480@nixpkgs.nixlore.dev>
In-Reply-To: <126439.rc648840864@nixpkgs.nixlore.dev>
References: <126439@nixpkgs.nixlore.dev> <126439.rc648840864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126439#discussion_r649383480
X-GitHub-Login: Artturin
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

i'll setup my editor to remove those automatically
