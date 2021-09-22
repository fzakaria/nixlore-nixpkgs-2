From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: fix privateNetwork docs
Date: Wed, 22 Sep 2021 19:54:01 +0000
Message-ID: <117671.rc714263112@nixpkgs.nixlore.dev>
In-Reply-To: <117671.patch.96b21f74013b@nixpkgs.nixlore.dev>
References: <117671@nixpkgs.nixlore.dev> <117671.patch.96b21f74013b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117671#discussion_r714263112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -572,13 +572,15 @@ in
>                type = types.bool;
>                default = false;
>                description = ''
> -                Whether to give the container its own private virtual
> -                Ethernet interface.  The interface is called
> -                <literal>eth0</literal>, and is hooked up to the interface
> +                Whether to disconnect networking of the container from the host.

That sounds like the container has no network at all which is not the case.
