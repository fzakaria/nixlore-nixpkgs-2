From: "hypersw" <hypersw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Fri, 08 Jan 2021 08:44:14 +0000
Message-ID: <108750.rc553811552@nixpkgs.nixlore.dev>
In-Reply-To: <108750.rc553807708@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev> <108750.rc553807708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#discussion_r553811552
X-GitHub-Login: hypersw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -79,7 +68,7 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    meta = with stdenv.lib; {
> -    description = "An orthodox file manager";
> +    description = "Linux port of FAR Manager v2 (http://farmanager.com/)";

Homepage is the upstream project, which is a Linux port of the original Windows product. This link is to the original product which might be better recognized. Can we keep it?
