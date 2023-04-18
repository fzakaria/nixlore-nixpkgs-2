From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abiword: fix cross
Date: Tue, 18 Apr 2023 03:07:43 +0000
Message-ID: <226557.rc1169441789@nixpkgs.nixlore.dev>
In-Reply-To: <226557.rc1168579041@nixpkgs.nixlore.dev>
References: <226557@nixpkgs.nixlore.dev> <226557.rc1168579041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226557#discussion_r1169441789
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/abiword/default.nix b/pkgs/applications/office/abiword/default.nix
> @@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      pkg-config
>      wrapGAppsHook
> +    perl

Enabled `strictDeps` in https://github.com/NixOS/nixpkgs/pull/226557/commits/890b58c5b39ca75f6eb31210ce42893c29f0db29
