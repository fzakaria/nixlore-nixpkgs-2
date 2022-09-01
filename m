From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/endlessh-go: add module
Date: Thu, 01 Sep 2022 08:44:18 +0000
Message-ID: <187026.rc960383555@nixpkgs.nixlore.dev>
In-Reply-To: <187026.rc960379887@nixpkgs.nixlore.dev>
References: <187026@nixpkgs.nixlore.dev> <187026.rc960379887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187026#discussion_r960383555
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/endlessh-go.nix b/nixos/modules/services/security/endlessh-go.nix
> @@ -0,0 +1,136 @@
> [...]
> +{
> +  options.services.endlessh-go = {
> +    enable = mkEnableOption "endlessh-go service";
> +
> +    listenAddress = mkOption {
> +      type = types.str;
> +      default = "0.0.0.0";
> +      example = "[::]";

I kept the upstream [default](https://github.com/shizunge/endlessh-go#usage):
```
  -host string
        SSH listening address (default "0.0.0.0")
```
