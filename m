From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Tue, 04 Jan 2022 21:23:20 +0000
Message-ID: <153211.rc778397448@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc778395907@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc778395907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r778397448
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config-minimal.nix b/nixos/lib/eval-config-minimal.nix
> @@ -0,0 +1,47 @@
> +let
> +  # The warning is in a top-level let binding so it is only printed once.
> +  experimentalWarning = warn "lib.nixos.evalModules is experimental and subject to change. See nixos/lib/default.nix" null;

Considering the relative prominence of `nixos/lib/eval-config.nix` as the "more pure than `nixos/default.nix`" entrypoint, I don't think we can keep this file secret, hence the location of the warning.
