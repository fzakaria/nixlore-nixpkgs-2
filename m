From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Thu, 19 Jan 2023 16:06:31 +0000
Message-ID: <210666.rc1081490511@nixpkgs.nixlore.dev>
In-Reply-To: <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1081490511
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,291 @@
> [...]
> +
> +      wakeups = mkOption {
> +        default = {};
> +        type = with types; attrsOf wakeupType;
> +        description = mdDoc ''
> +          Checks for wake up.  For more information, see:
> +          - [](https://autosuspend.readthedocs.io/en/v${version}/configuration_file.html#wake-up-check-configuration)
> +          - [](https://autosuspend.readthedocs.io/en/v${version}/available_wakeups.html)

```suggestion
          - <https://autosuspend.readthedocs.io/en/v${version}/configuration_file.html#wake-up-check-configuration>
          - <https://autosuspend.readthedocs.io/en/v${version}/available_wakeups.html>
```
