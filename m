From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Tue, 26 Jan 2021 16:28:32 +0000
Message-ID: <110822.rc564650402@nixpkgs.nixlore.dev>
In-Reply-To: <110822.patch.ddd8849c8273@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.patch.ddd8849c8273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r564650402
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,113 @@
> [...]
> +        PrivateUsers = "true";
> +        ProtectHostname = "true";
> +        ProtectClock = "true";
> +        ProtectKernelTunables = "true";
> +        ProtectKernelModules = "true";
> +        ProtectKernelLogs = "true";
> +        ProtectControlGroups = "true";
> +        RestrictAddressFamilies = "AF_INET AF_INET6";

```suggestion
        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" ];
```
