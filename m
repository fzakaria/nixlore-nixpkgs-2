From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcstat: 2017-05-28 -> 0.0.1
Date: Sun, 27 Feb 2022 21:04:23 +0000
Message-ID: <161341.rc815491611@nixpkgs.nixlore.dev>
In-Reply-To: <161341.patch.60779b767755@nixpkgs.nixlore.dev>
References: <161341@nixpkgs.nixlore.dev> <161341.patch.60779b767755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161341#discussion_r815491611
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pcstat/default.nix b/pkgs/tools/system/pcstat/default.nix
> @@ -1,19 +1,17 @@
> -{ lib, buildGoPackage, fetchFromGitHub }:
> +{ lib, buildGoModule, fetchFromGitHub }:
>  
> -buildGoPackage {
> +buildGoModule rec {
>    pname = "pcstat-unstable";

Do we keep the `unstable` part now that there is an actual versioning?

(granted it's an early version but [according to nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming) the `-unstable` suffix is used when fetching a git commit and not a version tag)
