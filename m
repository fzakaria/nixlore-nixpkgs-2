From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add cachix-agent service
Date: Fri, 14 Jan 2022 15:01:08 +0000
Message-ID: <155009.rc784912473@nixpkgs.nixlore.dev>
In-Reply-To: <155009.patch.91cc0cf63bc9@nixpkgs.nixlore.dev>
References: <155009@nixpkgs.nixlore.dev> <155009.patch.91cc0cf63bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155009#discussion_r784912473
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/cachix-agent/default.nix b/nixos/modules/services/system/cachix-agent/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  options.services.cachix-agent = {
> +    enable = mkEnableOption "Cachix Deploy Agent: https://docs.cachix.org/deploy/";
> +
> +    name = mkOption {
> +      type = types.str;
> +      description = "Agent name, usually same as the hostname";
> +      default = config.networking.hostName;

```suggestion
      default = config.networking.hostName;
      defaultText = "config.networking.hostName";
```
