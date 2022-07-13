From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/flake/source-info: new module
Date: Wed, 13 Jul 2022 12:39:21 +0000
Message-ID: <179772.rc920028663@nixpkgs.nixlore.dev>
In-Reply-To: <179772.patch.a2ec1c5fca5f@nixpkgs.nixlore.dev>
References: <179772@nixpkgs.nixlore.dev> <179772.patch.a2ec1c5fca5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179772#discussion_r920028663
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/flake/source-info.nix b/nixos/modules/flake/source-info.nix
> @@ -0,0 +1,31 @@
> [...]
> +{
> +  options = {
> +
> +    system.nixos.configuration.sourceInfo = mkOption {
> +      type = types.attrsOf types.anything;
> +      default = {};
> +      example = "self.sourceInfo";
> +      description = ''

You could do this and then write markdown if you like

```suggestion
      description = lib.mdDoc ''
```
