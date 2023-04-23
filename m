From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] license-cli: init at 3.0.0
Date: Sun, 23 Apr 2023 21:20:53 +0000
Message-ID: <227566.rc1174654270@nixpkgs.nixlore.dev>
In-Reply-To: <227566.patch.e82387e64bc3@nixpkgs.nixlore.dev>
References: <227566@nixpkgs.nixlore.dev> <227566.patch.e82387e64bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227566#discussion_r1174654270
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/license-cli/default.nix b/pkgs/tools/misc/license-cli/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pname = "license-cli";
> +  version = "3.0.0";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~zethra";
> +    repo = "license";
> +    rev = version;
> +    sha256 = "sha256-M5ypymJ99T4Vc7XSmqNb69yBLgSYu9I+6FEQvtFGUf0=";

```suggestion
    hash = "sha256-M5ypymJ99T4Vc7XSmqNb69yBLgSYu9I+6FEQvtFGUf0=";
```
