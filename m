From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperjam: init at 1.2
Date: Mon, 21 Aug 2023 17:55:31 +0000
Message-ID: <216782.rc1300464506@nixpkgs.nixlore.dev>
In-Reply-To: <216782.patch.4dc6fa5a7685@nixpkgs.nixlore.dev>
References: <216782@nixpkgs.nixlore.dev> <216782.patch.4dc6fa5a7685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216782#discussion_r1300464506
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/paperjam/default.nix b/pkgs/applications/misc/paperjam/default.nix
> @@ -0,0 +1,38 @@
> +{ lib , stdenv, fetchgit, qpdf, libpaper, asciidoc, }:

```suggestion
{ lib 
, stdenv
, fetchgit
, asciidoc
, libpaper
, qpdf
}:
```
