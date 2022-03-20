From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos: systemd: split module up into multiple files
Date: Sun, 20 Mar 2022 13:47:55 +0000
Message-ID: <164016.rc830619514@nixpkgs.nixlore.dev>
In-Reply-To: <164016.patch.92af44e04df3@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev> <164016.patch.92af44e04df3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016#discussion_r830619514
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -0,0 +1,105 @@
> [...]
> +        and if that does not exist either, the default output will be used.
> +      '';
> +    };
> +  };
> +
> +  config = {
> +    systemd.additionalUpstreamSystemUnits = [
> +      # Temporary file creation / cleanup.

```suggestion

```
