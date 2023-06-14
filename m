From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse.tools.synadm: 0.41.2 -> 0.41.3
Date: Wed, 14 Jun 2023 17:04:01 +0000
Message-ID: <237796.rc1229926853@nixpkgs.nixlore.dev>
In-Reply-To: <237796.r1479937447@nixpkgs.nixlore.dev>
References: <237796@nixpkgs.nixlore.dev> <237796.r1479937447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237796#discussion_r1229926853
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -47,3 +47,5 @@
>  - A new option was added to the virtualisation module that enables specifying explicitly named network interfaces in QEMU VMs. The existing `virtualisation.vlans` is still supported for cases where the name of the network interface is irrelevant.
> 
>  - `services.nginx` gained a `defaultListen` option at server-level with support for PROXY protocol listeners, also `proxyProtocol` is now exposed in `services.nginx.virtualHosts.<name>.listen` option. It is now possible to run PROXY listeners and non-PROXY listeners at a server-level, see [#213510](https://github.com/NixOS/nixpkgs/pull/213510/) for more details.
> +
> +- `matrix-synapse-tools.synadm` updated to 0.41.3 following a break of some of the CLI commands.

```suggestion
```

Not needed
