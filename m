From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hacksaw: init as 1.0.4
Date: Sun, 13 Sep 2020 16:31:42 +0000
Message-ID: <97891.rc487549723@nixpkgs.nixlore.dev>
In-Reply-To: <97891.patch.fbe690aaee4a@nixpkgs.nixlore.dev>
References: <97891@nixpkgs.nixlore.dev> <97891.patch.fbe690aaee4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97891#discussion_r487549723
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hacksaw/default.nix b/pkgs/tools/misc/hacksaw/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  buildInputs = [ libXrandr libX11 ];
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-HRYTiccXU8DboAwZAr2gfzXUs8igSiFDpOEGtHpI0dA=";
> +  };
> +
> +  cargoSha256 = "sha256-82fnb0Ay7qJhVDtDqWzVI959dkuGsS5oPzCcPihWuQU=";

```
$ nix-hash --to-base32 --type sha256 sha256-82fnb0Ay7qJhVDtDqWzVI959dkuGsS5oPzCcPihWuQU=
01draql3x71h7xl2xcc69dv7vpi3smnajhrvaihs5vij81pyfrzk
```
```suggestion
  cargoSha256 = "01draql3x71h7xl2xcc69dv7vpi3smnajhrvaihs5vij81pyfrzk";
```
