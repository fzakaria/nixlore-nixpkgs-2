From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC/WiP] Init keylime and its services
Date: Sun, 22 Oct 2023 21:20:16 +0000
Message-ID: <255540.rc1367971410@nixpkgs.nixlore.dev>
In-Reply-To: <255540.patch.8e95db81aed5@nixpkgs.nixlore.dev>
References: <255540@nixpkgs.nixlore.dev> <255540.patch.8e95db81aed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255540#discussion_r1367971410
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/keylime-agent.nix b/nixos/modules/services/security/keylime-agent.nix
> @@ -0,0 +1,83 @@
> [...]
> +{
> +  options = {
> +    services.keylime-agent = {
> +      enable = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = lib.mdDoc "Whether to enable keylime-agent service.";
> +      };

```suggestion
      enable = mkEnableOption (mdDoc "the keylime-agent service");
```
