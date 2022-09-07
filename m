From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Wed, 07 Sep 2022 03:17:21 +0000
Message-ID: <173225.rc964343336@nixpkgs.nixlore.dev>
In-Reply-To: <173225.patch.3db955db9188@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev> <173225.patch.3db955db9188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#discussion_r964343336
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, libuuid
> +, openjdk11
> +, gperftools
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "surelog";
> +  version = "v1.36";

In the meantime, there is now a v1.37. Which is interesting, because now there is also a corresponding tag `v0.9.1.37` in UHDM, which was previously untagged.
