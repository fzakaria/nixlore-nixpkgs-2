From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wambo: init at 0.3.1
Date: Sat, 18 Feb 2023 02:50:23 +0000
Message-ID: <216862.rc1110529040@nixpkgs.nixlore.dev>
In-Reply-To: <216862.patch.cd413c3abe98@nixpkgs.nixlore.dev>
References: <216862@nixpkgs.nixlore.dev> <216862.patch.cd413c3abe98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216862#discussion_r1110529040
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wambo/default.nix b/pkgs/development/tools/wambo/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "wambo";
> +  version = "0.3.1";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-WZQgQmoFmsWLgPYRWonJmyKq9IIJ+a6J+O19XPppJG4=";

```suggestion
    hash = "sha256-WZQgQmoFmsWLgPYRWonJmyKq9IIJ+a6J+O19XPppJG4=";
```
