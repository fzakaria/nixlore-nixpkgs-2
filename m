From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.colord: fix build
Date: Fri, 01 Jul 2022 01:01:25 +0000
Message-ID: <179682.rc911540480@nixpkgs.nixlore.dev>
In-Reply-To: <179682.patch.46339db687cb@nixpkgs.nixlore.dev>
References: <179682@nixpkgs.nixlore.dev> <179682.patch.46339db687cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179682#discussion_r911540480
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colord/default.nix b/pkgs/tools/misc/colord/default.nix
> @@ -72,7 +74,7 @@ stdenv.mkDerivation rec {
>      pkg-config
>      shared-mime-info
>      vala
> -    wrapGAppsHook
> +    wrapGAppsNoGuiHook

Diff of wrappers looks good.
