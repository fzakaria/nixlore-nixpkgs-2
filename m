From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Thu, 27 Jan 2022 21:59:08 +0000
Message-ID: <157046.rc794032448@nixpkgs.nixlore.dev>
In-Reply-To: <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r794032448
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,486 @@
> [...]
> +  configFile = settingsFormat.generate "headscale.yaml" settings;
> +in
> +{
> +  options = {
> +    services.headscale = {
> +      enable = mkEnableOption ''
> +        Whether to enable the headscale coordination server for Tailscale.
> +      '';

```suggestion
      enable = mkEnableOption "the headscale coordination server for Tailscale"';
```
`mkEnableOption` provides part of that text.
