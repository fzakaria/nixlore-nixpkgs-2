From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.protoc-gen-swagger: init at b572618d0aadcef63224bf85ebba05270b573a53
Date: Sun, 04 Jun 2023 13:24:25 +0000
Message-ID: <235928.rc1216699869@nixpkgs.nixlore.dev>
In-Reply-To: <235928.patch.75dd5ad799c3@nixpkgs.nixlore.dev>
References: <235928@nixpkgs.nixlore.dev> <235928.patch.75dd5ad799c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235928#discussion_r1216699869
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protoc-gen-swagger/default.nix b/pkgs/development/python-modules/protoc-gen-swagger/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "protoc-gen-swagger";
> +  version = "b572618d0aadcef63224bf85ebba05270b573a53";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "universe-proton";
> +    repo = pname;

```suggestion
    repo = "proto-gen-swagger";
```
