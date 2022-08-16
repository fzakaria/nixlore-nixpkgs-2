From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Tue, 16 Aug 2022 13:24:38 +0000
Message-ID: <186917.rc946774153@nixpkgs.nixlore.dev>
In-Reply-To: <186917.patch.5c301475fca3@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.patch.5c301475fca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r946774153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/vosk.nix b/nixos/modules/services/audio/vosk.nix
> @@ -0,0 +1,89 @@
> [...]
> +      type = types.package;
> +      default = pkgs.vosk-server;
> +      defaultText = literalExpression "pkgs.vosk-server";
> +      description = "The package to use for the Vosk server.";
> +    };
> +    interface = mkOption {
> +      type = types.str;
> +      default = "0.0.0.0";

```suggestion
      default = "127.0.0.1";
```
