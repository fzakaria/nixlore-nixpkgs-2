From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Sun, 10 Jul 2022 21:05:25 +0000
Message-ID: <181013.rc917446491@nixpkgs.nixlore.dev>
In-Reply-To: <181013.rc917443215@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev> <181013.rc917443215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#discussion_r917446491
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peroxide.nix b/nixos/modules/services/networking/peroxide.nix
> @@ -0,0 +1,180 @@
> [...]
> +    stateDir = mkOption {
> +      type = types.str;
> +      default = "/var/lib/peroxide";
> +      description = ''
> +        The state directory, where the cookie-jar, certs, credential store, and
> +        log files live.
> +      '';
> +    };

Searching for `stateDir` on search.nixos.org/options returns only a single page worth of results, so making it configurable does not appear to be the norm.  I'm happy to move it to a `let` binding.
