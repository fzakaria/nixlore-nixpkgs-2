From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: don't fixup on darwin
Date: Thu, 08 Dec 2022 08:29:50 +0000
Message-ID: <204015.rc1043060481@nixpkgs.nixlore.dev>
In-Reply-To: <204015.patch.0d5ad9bbd003@nixpkgs.nixlore.dev>
References: <204015@nixpkgs.nixlore.dev> <204015.patch.0d5ad9bbd003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204015#discussion_r1043060481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/darwin.nix b/pkgs/applications/misc/1password-gui/darwin.nix
> @@ -18,4 +18,6 @@ stdenv.mkDerivation {
>      mkdir -p $out/Applications
>      cp -r *.app $out/Applications
>    '';
> +
> +  dontFixup = true;

This needs a comment
