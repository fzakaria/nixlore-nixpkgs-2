From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rootbar: init at unstable-2020-11-13
Date: Thu, 07 Jan 2021 14:47:33 +0000
Message-ID: <108671.rc553372967@nixpkgs.nixlore.dev>
In-Reply-To: <108671.patch.d27f7928e607@nixpkgs.nixlore.dev>
References: <108671@nixpkgs.nixlore.dev> <108671.patch.d27f7928e607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108671#discussion_r553372967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rootbar/default.nix b/pkgs/applications/misc/rootbar/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rootbar";
> +  version = "unstable-2020-11-13";
> +
> +  src = fetchhg {
> +    url = "https://hg.sr.ht/~scoopta/rootbar";

We can't fetch via git from that?
