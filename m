From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Sat, 24 Dec 2022 21:29:41 +0000
Message-ID: <207567.rc1056874820@nixpkgs.nixlore.dev>
In-Reply-To: <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev> <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#discussion_r1056874820
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,152 @@
> [...]
> +    '';
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ stunkymonkey ];
> +
> +  options.services.photoprism = with lib; {
> +
> +    enable = mkEnableOption (lib.mdDoc ''Photoprism web server'');

```suggestion
    enable = mkEnableOption (lib.mdDoc "Photoprism web server");
```
