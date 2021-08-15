From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sun, 15 Aug 2021 22:04:38 +0000
Message-ID: <133984.rc689149555@nixpkgs.nixlore.dev>
In-Reply-To: <133984.rc689005070@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.rc689005070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r689149555
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/pages.nix b/pkgs/applications/version-management/sourcehut/pages.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-z9w8v5e6LY6VUEczltyD55KEUUH7Gw1vUO00KPmT+D8=";
> +  };
> +
> +in
> +buildGoModule {
> +  inherit src version;
> +  pname = "pagessrht";

Done. (with fixing the `rev = version`).
