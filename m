From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owofetch: init at 0.3.1
Date: Sun, 02 Oct 2022 14:07:30 +0000
Message-ID: <194070.rc985245003@nixpkgs.nixlore.dev>
In-Reply-To: <194070.patch.ace9a4895445@nixpkgs.nixlore.dev>
References: <194070@nixpkgs.nixlore.dev> <194070.patch.ace9a4895445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194070#discussion_r985245003
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/owofetch/default.nix b/pkgs/tools/misc/owofetch/default.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "owofetch-rs";

The repository name is `owofetch-rs`, but in the `Cargo.toml` the package name is `owofetch`.  This also keeps it consistent with the file path.

```suggestion
  pname = "owofetch";
```
