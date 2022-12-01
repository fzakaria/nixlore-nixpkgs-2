From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readarr: init at 0.1.4.1596
Date: Thu, 01 Dec 2022 11:30:26 +0000
Message-ID: <203487.rc1037000001@nixpkgs.nixlore.dev>
In-Reply-To: <203487.patch.e7f54823b1f8@nixpkgs.nixlore.dev>
References: <203487@nixpkgs.nixlore.dev> <203487.patch.e7f54823b1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203487#discussion_r1037000001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/readarr.nix b/nixos/modules/services/misc/readarr.nix
> @@ -0,0 +1,89 @@
> [...]
> +{
> +  options = {
> +    services.readarr = {
> +      enable = mkEnableOption (lib.mdDoc "Readarr");
> +
> +      dataDir = mkOption {
> +        type = types.str;
> +        default = "/var/lib/readarr/.config/Readarr";

```suggestion
        default = "/var/lib/readarr/";
```
This would be more like other services work
