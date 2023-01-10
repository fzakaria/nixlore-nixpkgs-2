From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swc: init at 0.91.19
Date: Tue, 10 Jan 2023 02:29:34 +0000
Message-ID: <205420.rc1065279833@nixpkgs.nixlore.dev>
In-Reply-To: <205420.patch.b397c8b21616@nixpkgs.nixlore.dev>
References: <205420@nixpkgs.nixlore.dev> <205420.patch.b397c8b21616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205420#discussion_r1065279833
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/swc/default.nix b/pkgs/development/tools/swc/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "swc";
> +  version = "0.91.12";
> +
> +  src = fetchCrate {
> +    inherit version;
> +    pname = "swc_cli";

```suggestion
    pname = "swc_cli";
    inherit version;
```
