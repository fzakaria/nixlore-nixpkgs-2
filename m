From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passerine: init at 0.9.2
Date: Tue, 01 Jun 2021 14:38:12 +0000
Message-ID: <119054.rc643164686@nixpkgs.nixlore.dev>
In-Reply-To: <119054.patch.766e933d9c77@nixpkgs.nixlore.dev>
References: <119054@nixpkgs.nixlore.dev> <119054.patch.766e933d9c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119054#discussion_r643164686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/passerine/default.nix b/pkgs/development/compilers/passerine/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "passerine";
> +  version = "0.9.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "vrtbl";
> +    repo = "passerine";
> +    rev = "dd8a6f5efc5dcb03d45b102f61cc8a50d46e8e98";

```suggestion
    rev = "v${version}";
```
