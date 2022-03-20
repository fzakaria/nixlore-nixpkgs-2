From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos: systemd: split module up into multiple files
Date: Sun, 20 Mar 2022 13:46:36 +0000
Message-ID: <164016.rc830619343@nixpkgs.nixlore.dev>
In-Reply-To: <164016.patch.92af44e04df3@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev> <164016.patch.92af44e04df3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016#discussion_r830619343
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -0,0 +1,132 @@
> [...]
> +        Whether to forward log messages to syslog.
> +      '';
> +    };
> +  };
> +
> +  config = {
> +    systemd.additionalUpstreamSystemUnits = [
> +      # Journal.

```suggestion

```
