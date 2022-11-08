From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: enable davix and ssl support
Date: Tue, 08 Nov 2022 09:11:34 +0000
Message-ID: <200096.rc1016328701@nixpkgs.nixlore.dev>
In-Reply-To: <200096.rc1016216817@nixpkgs.nixlore.dev>
References: <200096@nixpkgs.nixlore.dev> <200096.rc1016216817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200096#discussion_r1016328701
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -66,6 +68,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper cmake pkg-config git ];
>    buildInputs = [
> +    davix

Should we add an input argument `enableDavix` to control related `buildInputs` and `cmakeFlags`?
