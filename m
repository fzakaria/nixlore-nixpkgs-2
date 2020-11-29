From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plik: init at 1.3.1
Date: Sun, 29 Nov 2020 15:01:50 +0000
Message-ID: <103705.rc532221592@nixpkgs.nixlore.dev>
In-Reply-To: <103705.patch.fc2ae7d79e31@nixpkgs.nixlore.dev>
References: <103705@nixpkgs.nixlore.dev> <103705.patch.fc2ae7d79e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103705#discussion_r532221592
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plikd.nix b/nixos/modules/services/misc/plikd.nix
> @@ -0,0 +1,82 @@
> [...]
> +  options = {
> +    services.plikd = {
> +      enable = mkEnableOption "the plikd server";
> +
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Open ports in the firewall for the plikd";

```suggestion
        description = "Open ports in the firewall for the plikd.";
```
