From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/nix-daemon: Amend daemon(CPU|IO)Sched(Policy|Class) description
Date: Fri, 26 Nov 2021 21:45:58 +0000
Message-ID: <147497.rc757701091@nixpkgs.nixlore.dev>
In-Reply-To: <147497.patch.8c654134d6c9@nixpkgs.nixlore.dev>
References: <147497@nixpkgs.nixlore.dev> <147497.patch.8c654134d6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147497#discussion_r757701091
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -190,15 +190,28 @@ in
> [...]
> +
> +          Please note that while using the <literal>idle</literal> policy may
> +          greatly improve responsiveness of a system performing expensive
> +          builds, it may also slow down and potentially starve crucial
> +          configuration updates during load.
> +
> +          <literal>idle</literal> may therefore be a sensible policy for
> +          systems that experience only intermittend phases of high CPU load,

```suggestion
          systems that experience only intermittent phases of high CPU load,
```
