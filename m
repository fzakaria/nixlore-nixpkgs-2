From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: init at 0.3.0
Date: Wed, 09 Jun 2021 23:34:58 +0000
Message-ID: <126208.rc648750700@nixpkgs.nixlore.dev>
In-Reply-To: <126208.patch.90396777fb56@nixpkgs.nixlore.dev>
References: <126208@nixpkgs.nixlore.dev> <126208.patch.90396777fb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126208#discussion_r648750700
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
> @@ -0,0 +1,25 @@
> +{ fetchFromGitHub, lib, rustPlatform }:
> +let
> +  pname = "helix";
> +  version = "0.0.10";
> +in
> +rustPlatform.buildRustPackage {
> +  inherit pname version;

```suggestion

rustPlatform.buildRustPackage rec {
  pname = "helix";
  version = "0.0.10";
```
