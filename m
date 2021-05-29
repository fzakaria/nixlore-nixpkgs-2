From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Sat, 29 May 2021 01:02:34 +0000
Message-ID: <123426.rc641868041@nixpkgs.nixlore.dev>
In-Reply-To: <123426.patch.dd54ac56484f@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev> <123426.patch.dd54ac56484f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#discussion_r641868041
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane_extra_backends/brscan5.nix b/nixos/modules/services/hardware/sane_extra_backends/brscan5.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +in
> +
> +{
> +  options = {
> +
> +    hardware.sane.brscan5.enable =
> +      mkEnableOption "Brother's brscan5 scan backend" // {

Does this actually render the way one might think it would? :thinking:
