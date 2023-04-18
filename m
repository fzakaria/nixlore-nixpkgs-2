From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abiword: fix cross
Date: Tue, 18 Apr 2023 02:49:16 +0000
Message-ID: <226557.rc1169433892@nixpkgs.nixlore.dev>
In-Reply-To: <226557.rc1168579041@nixpkgs.nixlore.dev>
References: <226557@nixpkgs.nixlore.dev> <226557.rc1168579041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226557#discussion_r1169433892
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

> And it can be removed from `buildInputs`.

Done: ee02ef0185e0

> Also shall we take the chance to set strictDeps?

Testing that now.

`strictDeps` has always felt a bit mysterious to me; the documentation doesn't say exactly what it does.
