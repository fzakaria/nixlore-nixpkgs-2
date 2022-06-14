From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.37.0 -> 0.39.0
Date: Tue, 14 Jun 2022 12:51:50 +0000
Message-ID: <177502.rc896778199@nixpkgs.nixlore.dev>
In-Reply-To: <177502.patch.499c8b248412@nixpkgs.nixlore.dev>
References: <177502@nixpkgs.nixlore.dev> <177502.patch.499c8b248412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177502#discussion_r896778199
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/grype/default.nix b/pkgs/tools/security/grype/default.nix
> @@ -59,6 +60,7 @@ buildGoModule rec {
>    '';
>  
>    meta = with lib; {
> +    broken = stdenv.isDarwin;

it's only x86_64 darwin, also please add a comment linking to the issue (see syft)
