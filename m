From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitui: 0.9.1 -> 0.10.1
Date: Mon, 12 Oct 2020 17:53:08 +0000
Message-ID: <97374.rc503447755@nixpkgs.nixlore.dev>
In-Reply-To: <97374.patch.866ce944021d@nixpkgs.nixlore.dev>
References: <97374@nixpkgs.nixlore.dev> <97374.patch.866ce944021d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97374#discussion_r503447755
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gitui/default.nix b/pkgs/applications/version-management/git-and-tools/gitui/default.nix
> @@ -1,24 +1,19 @@
> [...]
> -
> +{ stdenv, rustPlatform, fetchFromGitHub, libiconv, xorg, python3, Security }:
>  rustPlatform.buildRustPackage rec {
>    pname = "gitui";
> -  version = "0.9.1";
> -
> -  src = fetchFromGitHub {
> +  version = "0.10.1";  src = fetchFromGitHub {

```suggestion
  version = "0.10.1";
  
  src = fetchFromGitHub {
```
