From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] v2raya: init at unstable-2022-02-06
Date: Thu, 24 Feb 2022 14:27:28 +0000
Message-ID: <158554.rc813931650@nixpkgs.nixlore.dev>
In-Reply-To: <158554.patch.0caf6579ab15@nixpkgs.nixlore.dev>
References: <158554@nixpkgs.nixlore.dev> <158554.patch.0caf6579ab15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158554#discussion_r813931650
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -0,0 +1,32 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf config.services.v2raya.enable {
> +    systemd.services.v2raya = {
> +      unitConfig = {
> +        Description = "v2rayA service";
> +        Documentation = https://github.com/v2rayA/v2rayA/wiki;

```suggestion
        Documentation = "https://github.com/v2rayA/v2rayA/wiki";
```
