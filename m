From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crate2nix: init at 0.8.0
Date: Tue, 17 Nov 2020 08:59:23 +0000
Message-ID: <104027.rc524986751@nixpkgs.nixlore.dev>
In-Reply-To: <104027.patch.011ecb8f904d@nixpkgs.nixlore.dev>
References: <104027@nixpkgs.nixlore.dev> <104027.patch.011ecb8f904d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104027#discussion_r524986751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/crate2nix/default.nix b/pkgs/development/tools/rust/crate2nix/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "crate2nix";
> +  version = "0.8.0";
> +
> +  src = fetchFromGitHub
> +    {

```suggestion
  src = fetchFromGitHub {
```
