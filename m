From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-thumbs: init at 0.7.1
Date: Fri, 04 Mar 2022 13:51:59 +0000
Message-ID: <162121.rc819585888@nixpkgs.nixlore.dev>
In-Reply-To: <162121.patch.3dc0287de026@nixpkgs.nixlore.dev>
References: <162121@nixpkgs.nixlore.dev> <162121.patch.3dc0287de026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162121#discussion_r819585888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/thumbs/default.nix b/pkgs/tools/misc/thumbs/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, rustPlatform, fetchFromGitHub }:
> +rustPlatform.buildRustPackage rec {

```suggestion
{ lib, rustPlatform, fetchFromGitHub }:

rustPlatform.buildRustPackage rec {
```
