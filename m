From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Misc cleanups and minor formatting
Date: Tue, 09 Nov 2021 14:36:07 +0000
Message-ID: <145101.rc745676577@nixpkgs.nixlore.dev>
In-Reply-To: <145101.patch.4ee38da0c686@nixpkgs.nixlore.dev>
References: <145101@nixpkgs.nixlore.dev> <145101.patch.4ee38da0c686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145101#discussion_r745676577
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/metar/default.nix b/pkgs/applications/misc/metar/default.nix
> @@ -2,10 +2,11 @@
> [...]
>  stdenv.mkDerivation {
>    pname = "metar";
> -  version = "20161013.1";
> +  version = "unstable-2017-02-17";
>  
> -  src = fetchgit {
> -    url = "https://github.com/keesL/metar.git";
> +  src = fetchFromGitHub {

fetchgit above needs to be changed to fetchFromGitHub
