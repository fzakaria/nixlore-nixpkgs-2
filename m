From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update asciidoctor version and add bibtex extension
Date: Sun, 21 Mar 2021 03:09:27 +0000
Message-ID: <106971.rc598212705@nixpkgs.nixlore.dev>
In-Reply-To: <106971.patch.f83f10a338f5@nixpkgs.nixlore.dev>
References: <106971@nixpkgs.nixlore.dev> <106971.patch.f83f10a338f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106971#discussion_r598212705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoctor/default.nix b/pkgs/tools/typesetting/asciidoctor/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, bundlerApp, makeWrapper,
> +{ lib, bundlerApp, makeWrapper, libxslt,

I don' think this input is used anywhere.
