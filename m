From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 06 Mar 2023 21:33:25 +0000
Message-ID: <193679.rc1127056134@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1126878266@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1126878266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1127056134
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nwaku/default.nix b/pkgs/tools/security/nwaku/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  nativeBuild ? false
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nwaku";
> +  version = "v0.15.0";
> +  commit = "e12b7cb4";
> +  name = "${pname}-${version}-${commit}";

We need the commit. We need it for the `fakeGit` script and I might as well use it in the `name`.
