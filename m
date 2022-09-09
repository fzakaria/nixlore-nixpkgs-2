From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kthxbye: init at 0.15
Date: Fri, 09 Sep 2022 17:03:47 +0000
Message-ID: <190496.rc967288873@nixpkgs.nixlore.dev>
In-Reply-To: <190496.patch.5a93846946dd@nixpkgs.nixlore.dev>
References: <190496@nixpkgs.nixlore.dev> <190496.patch.5a93846946dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190496#discussion_r967288873
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/kthxbye.nix b/nixos/modules/services/monitoring/kthxbye.nix
> @@ -0,0 +1,169 @@
> [...]
> +      ${concatStringsSep " " cfg.extraOptions}
> +  '';
> +
> +in
> +
> +{
> +  options.services.kthxbye = {
> +    enable = mkOption {

```suggestion
    enable = mkEnableOption "kthxbye alert acknowledgement management daemon";
```
