From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: add persistent option
Date: Wed, 30 Dec 2020 15:58:26 +0000
Message-ID: <107957.rc550242312@nixpkgs.nixlore.dev>
In-Reply-To: <107957.rc550178816@nixpkgs.nixlore.dev>
References: <107957@nixpkgs.nixlore.dev> <107957.rc550178816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107957#discussion_r550242312
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -89,13 +92,29 @@ in {
> [...]
> +          unit was last triggered is stored on disk. When the timer is
> +          activated, the service unit is triggered immediately if it
> +          would have been triggered at least once during the time when
> +          the timer was inactive. Such triggering is nonetheless
> +          subject to the delay imposed by RandomizedDelaySec=. This is
> +          useful to catch up on missed runs of the service when the
> +          system was powered down.
> +        '';

Release notes for Okapi are over there:

https://github.com/NixOS/nixpkgs/blob/7b968c79a15796c524b75a0e43d643e36aa10e97/nixos/doc/manual/release-notes/rl-2103.xml#L86
