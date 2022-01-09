From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: provide a typed interface to Exec directives
Date: Sun, 09 Jan 2022 18:05:23 +0000
Message-ID: <154154.rc780813909@nixpkgs.nixlore.dev>
In-Reply-To: <154154.patch.0a6a1fbf5334@nixpkgs.nixlore.dev>
References: <154154@nixpkgs.nixlore.dev> <154154.patch.0a6a1fbf5334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154154#discussion_r780813909
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -309,6 +430,16 @@ in rec {
> [...]
> +    };
> +
> +    postStopCommands = mkOption {
> +      type = types.listOf serviceCommandType;
> +      default = [ ];
> +      description = ''
> +        Commands executed after the service's main process
> +        has exited.Mutually exclusive with postStop.

```suggestion
        has exited. Mutually exclusive with postStop.
```
