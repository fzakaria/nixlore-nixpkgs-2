From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wapm-cli: init at 0.5.0
Date: Tue, 29 Dec 2020 02:06:41 +0000
Message-ID: <94675.rc549542334@nixpkgs.nixlore.dev>
In-Reply-To: <94675.patch.558327712176@nixpkgs.nixlore.dev>
References: <94675@nixpkgs.nixlore.dev> <94675.patch.558327712176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94675#discussion_r549542334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/wapm/cli/default.nix b/pkgs/tools/package-management/wapm/cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, Security
> +, stdenv
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "wapm-cli";
> +  version = "0.5.0";
> +  cargoSha256 = "1bx9rv6bkmkpysz0zfcwfv88r47d5nbzw0zwakqs3n7mdsyb4q2x";

```suggestion
```
