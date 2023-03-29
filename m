From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] netbox: 3.3.9 -> 3.4.7, netbox_3_3: init at 3.3.10, RFC42-style options, more tests
Date: Wed, 29 Mar 2023 09:59:26 +0000
Message-ID: <206983.rc1151691098@nixpkgs.nixlore.dev>
In-Reply-To: <206983.patch.70e95c699a21@nixpkgs.nixlore.dev>
References: <206983@nixpkgs.nixlore.dev> <206983.patch.70e95c699a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206983#discussion_r1151691098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -172,6 +172,10 @@ In addition to numerous new and upgraded packages, this release has the followin
>    - `services.openssh.ciphers` to `services.openssh.settings.Ciphers`
>    - `services.openssh.gatewayPorts` to `services.openssh.settings.GatewayPorts`
>  
> +- `netbox` was updated to 3.4. NixOS' `services.netbox.package` still defaults to 3.3 if `stateVersion` is earlier than 23.05. Please review upstream's [breaking changes](https://github.com/netbox-community/netbox/releases/tag/v3.4.0), and upgrade NetBox by either advancing `stateVersion` or changing `services.netbox.package`. Database migrations will be run automatically.

Please do not advise to change stateVersion because it would also change eg postgres version which is breaking.
