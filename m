From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goat: init at unstable-2022-08-15
Date: Thu, 28 Sep 2023 22:24:29 +0000
Message-ID: <257103.rc1340717508@nixpkgs.nixlore.dev>
In-Reply-To: <257103.rc1338830506@nixpkgs.nixlore.dev>
References: <257103@nixpkgs.nixlore.dev> <257103.rc1338830506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257103#discussion_r1340717508
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goat/package.nix b/pkgs/by-name/go/goat/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +, buildGoModule
> +,
> +}:
> +buildGoModule rec {
> +  pname = "goat";
> +  # Upstream currently isn't doing tags/releases, so using the Go pseudo-versioning instead.
> +  # See https://pkg.go.dev/github.com/blampe/goat?tab=versions.
> +  version = "v0.0.0-20220815015552-07bb911fe310";

https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
