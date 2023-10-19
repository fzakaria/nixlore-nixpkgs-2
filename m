From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 9.4.1 -> 10.0.3
Date: Thu, 19 Oct 2023 02:00:36 +0000
Message-ID: <253129.rc1364786931@nixpkgs.nixlore.dev>
In-Reply-To: <253129.rc1364023019@nixpkgs.nixlore.dev>
References: <253129@nixpkgs.nixlore.dev> <253129.rc1364023019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253129#discussion_r1364786931
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dhcpcd/default.nix b/pkgs/tools/networking/dhcpcd/default.nix
> @@ -12,24 +12,15 @@
> [...]
> -    sha256 = "sha256-qyxON+TsAKMwAI19b5P+dT/sgxpW6m1giGcf/boFpHc=";
> +    sha256 = "sha256-NXLOfSPGHiRDSagaT+37TAn9XtdcG4+wP9AvyGJi4Dc=";
>    };
>  
> -  patches = [
> -    # dhcpcd with privsep SIGSYS's on dhcpcd -U
> -    # https://github.com/NetworkConfiguration/dhcpcd/issues/147
> -    (fetchpatch {

Removed, thanks.
