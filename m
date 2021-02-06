From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ht-rust: init at 0.5.0
Date: Sat, 06 Feb 2021 11:16:38 +0000
Message-ID: <112110.rc571416280@nixpkgs.nixlore.dev>
In-Reply-To: <112110.patch.2f840975669f@nixpkgs.nixlore.dev>
References: <112110@nixpkgs.nixlore.dev> <112110.patch.2f840975669f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112110#discussion_r571416280
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ht-rust/default.nix b/pkgs/tools/networking/ht-rust/default.nix
> @@ -0,0 +1,32 @@
> +{ pkgs, rustPlatform, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "ht-rs-${version}";
> +  version = "0.4.0";
> +  src = fetchFromGitHub {

```suggestion

  src = fetchFromGitHub {
```
