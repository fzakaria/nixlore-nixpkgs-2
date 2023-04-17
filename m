From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abiword: fix cross
Date: Mon, 17 Apr 2023 12:00:03 +0000
Message-ID: <226557.rc1168579041@nixpkgs.nixlore.dev>
In-Reply-To: <226557.patch.10d06c610fb8@nixpkgs.nixlore.dev>
References: <226557@nixpkgs.nixlore.dev> <226557.patch.10d06c610fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226557#discussion_r1168579041
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/abiword/default.nix b/pkgs/applications/office/abiword/default.nix
> @@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      pkg-config
>      wrapGAppsHook
> +    perl

And it can be removed from `buildInputs`. Also shall we take the chance to set strictDeps?
