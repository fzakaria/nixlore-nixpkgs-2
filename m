From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/doc: dedocbookify
Date: Mon, 19 Jun 2023 16:14:50 +0000
Message-ID: <237557.c1597449587@nixpkgs.nixlore.dev>
In-Reply-To: <237557@nixpkgs.nixlore.dev>
References: <237557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237557#issuecomment-1597449587
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on latest nixpkgs master, I'm getting
```
error: function 'anonymous lambda' called with unexpected argument 'withManOptDedupPatch'

       at /nix/store/n221pwcnlhibmy6wkdih0nfv9bsf97k6-source/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix:1:1:

            1| { lib, stdenv, substituteAll, fetchurl, fetchpatch, findXMLCatalogs, writeScriptBin, ruby, bash }:
             | ^
            2|
```
could this be related ?
