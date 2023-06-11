From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pam: support Kanidm
Date: Sun, 11 Jun 2023 15:18:36 +0000
Message-ID: <236757.rc1225843793@nixpkgs.nixlore.dev>
In-Reply-To: <236757.rc1224374074@nixpkgs.nixlore.dev>
References: <236757@nixpkgs.nixlore.dev> <236757.rc1224374074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236757#discussion_r1225843793
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -43,3 +43,5 @@
>  - A new option was added to the virtualisation module that enables specifying explicitly named network interfaces in QEMU VMs. The existing `virtualisation.vlans` is still supported for cases where the name of the network interface is irrelevant.
> 
>  - `services.nginx` gained a `defaultListen` option at server-level with support for PROXY protocol listeners, also `proxyProtocol` is now exposed in `services.nginx.virtualHosts.<name>.listen` option. It is now possible to run PROXY listeners and non-PROXY listeners at a server-level, see [#213510](https://github.com/NixOS/nixpkgs/pull/213510/) for more details.
> +
> +- `services.kanidm.enablePam` will now also configure PAM services to use Kanidm's PAM module.

Removed the release notes entry.
