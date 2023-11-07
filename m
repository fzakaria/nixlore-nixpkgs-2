From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gfal2: init at 2.22.2; gfal2-python: init at 1.12.2; gfal2-util: init at 1.8.1
Date: Tue, 07 Nov 2023 00:57:45 +0000
Message-ID: <200100.rc1384219401@nixpkgs.nixlore.dev>
In-Reply-To: <200100.rc1027124243@nixpkgs.nixlore.dev>
References: <200100@nixpkgs.nixlore.dev> <200100.rc1027124243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200100#discussion_r1384219401
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gfal2/default.nix b/pkgs/development/libraries/gfal2/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +, davix-copy
> +, dcap
> +, libssh2
> +, libuuid
> +, xrootd
> +  # Flags
> +, doCheck ? true
> +, ...

Addressed by rewriting with fixed-point arguments (the `finalAttrs: { }` style of input arguments).
