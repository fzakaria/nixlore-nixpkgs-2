From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/looking-glass: init module
Date: Mon, 05 Jul 2021 09:08:45 +0000
Message-ID: <129282.rc663767292@nixpkgs.nixlore.dev>
In-Reply-To: <129282@nixpkgs.nixlore.dev>
References: <129282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129282#discussion_r663767292
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/looking-glass.nix b/nixos/modules/programs/looking-glass.nix
> @@ -0,0 +1,401 @@
> [...]
> +        fpsMin = mkOption {
> +          type = types.nullOr types.int;
> +          description = "Frame rate minimum (0 = disable - not recommended, -1 = auto detect)";
> +          default = null;
> +        };
> +        showFPS = mkOption {
> +          type = types.nullOr types.bool;
> +          description = "Enable the FPS & UPS display";

based on one of the errors,
i suspect the `&` here needs to be escaped for the manual to build
```suggestion
          description = "Enable the FPS &amp; UPS display";
```
