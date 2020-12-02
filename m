From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build from source
Date: Wed, 02 Dec 2020 02:28:32 +0000
Message-ID: <105636.rc533853952@nixpkgs.nixlore.dev>
In-Reply-To: <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
References: <105636@nixpkgs.nixlore.dev> <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105636#discussion_r533853952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/bin.nix b/pkgs/tools/security/ghidra/bin.nix
> @@ -0,0 +1,70 @@
> [...]
> +  };
> +
> +
> +in stdenv.mkDerivation rec {
> +
> +  pname = "ghidra";
> +  version = "9.2";
> +  versiondate = "20201113";

Please leave a comment here when to update which and where this can be found.
