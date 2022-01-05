From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Wed, 05 Jan 2022 03:03:21 +0000
Message-ID: <153211.rc778517552@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc778395907@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc778395907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r778517552
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config-minimal.nix b/nixos/lib/eval-config-minimal.nix
> @@ -0,0 +1,47 @@
> +let
> +  # The warning is in a top-level let binding so it is only printed once.
> +  experimentalWarning = warn "lib.nixos.evalModules is experimental and subject to change. See nixos/lib/default.nix" null;

Well, if you moved this stuff there, and then left a comment in say a read-me in `nixos/lib` that anything beyond `default.nix` was private and subject to change, I think that would give us a good push :).
