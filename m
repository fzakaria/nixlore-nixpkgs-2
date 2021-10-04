From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: avoid use of lib.optional with list in inputs
Date: Mon, 04 Oct 2021 17:03:21 +0000
Message-ID: <140493.rc721553196@nixpkgs.nixlore.dev>
In-Reply-To: <140493.rc721492798@nixpkgs.nixlore.dev>
References: <140493@nixpkgs.nixlore.dev> <140493.rc721492798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140493#discussion_r721553196
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pangomm/default.nix b/pkgs/development/libraries/pangomm/default.nix
> @@ -12,9 +12,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> -  nativeBuildInputs = [ pkg-config meson ninja python3 ] ++ lib.optional stdenv.isDarwin [
> -    ApplicationServices

I'm not sure that I follow, is this what you wanted? (I did another force push)
