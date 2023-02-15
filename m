From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: init at unstable-2022-09-30
Date: Wed, 15 Feb 2023 20:12:34 +0000
Message-ID: <194099.rc1107672440@nixpkgs.nixlore.dev>
In-Reply-To: <194099.patch.e9a48b35f5ed@nixpkgs.nixlore.dev>
References: <194099@nixpkgs.nixlore.dev> <194099.patch.e9a48b35f5ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194099#discussion_r1107672440
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tigerbeetle/default.nix b/pkgs/servers/tigerbeetle/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "tigerbeetle";
> +  version = "unstable-2022-09-30";
> +
> +  src = fetchFromGitHub {
> +    owner = "tigerbeetledb";
> +    repo = pname;

Minor nit: I would suggest using `repo = "tigerbeetle"` directly here. It reads slightly easier and will very unlikely be changed for this package.
