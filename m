From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nesthub: init at 1.2.0
Date: Mon, 20 Sep 2021 04:04:28 +0000
Message-ID: <138592.rc711865183@nixpkgs.nixlore.dev>
In-Reply-To: <138592.patch.64664c9658c1@nixpkgs.nixlore.dev>
References: <138592@nixpkgs.nixlore.dev> <138592.patch.64664c9658c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138592#discussion_r711865183
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nesthub.nix b/nixos/modules/services/misc/nesthub.nix
> @@ -0,0 +1,34 @@
> [...]
> +in {
> +  options = {
> +    services.nesthub = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to enable the Nesthub service.";
> +      };

```suggestion
      enable = mkEnableOption "the Nesthub service";
```
