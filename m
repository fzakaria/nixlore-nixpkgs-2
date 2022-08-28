From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] improve documentation for `nix.settings.sandbox`
Date: Sun, 28 Aug 2022 07:58:06 +0000
Message-ID: <188541.rc956685822@nixpkgs.nixlore.dev>
In-Reply-To: <188541.patch.82bf48c628e1@nixpkgs.nixlore.dev>
References: <188541@nixpkgs.nixlore.dev> <188541.patch.82bf48c628e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188541#discussion_r956685822
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -509,10 +509,17 @@ in
> [...]
>                  in builds by disallowing access to dependencies outside of the Nix
>                  store by using network and mount namespaces in a chroot environment.
> +                
>                  This is enabled by default even though it has a possible performance
>                  impact due to the initial setup time of a sandbox for each build. It
>                  doesn't affect derivation hashes, so changing this option will not
>                  trigger a rebuild of packages.
> +

Trailing whitespace
