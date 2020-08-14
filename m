From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Fri, 14 Aug 2020 22:49:25 +0000
Message-ID: <95369.rc470895724@nixpkgs.nixlore.dev>
In-Reply-To: <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r470895724
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/haskell/hasura/graphql-parser/default.nix b/pkgs/development/misc/haskell/hasura/graphql-parser/default.nix
> @@ -1,34 +1,35 @@
>  { mkDerivation, aeson, attoparsec, base, bytestring, containers
>  , criterion, fetchgit, filepath, hedgehog, hpack, prettyprinter
> -, protolude, regex-tdfa, scientific, stdenv, template-haskell, text
> +, protolude_0_3_0, regex-tdfa, scientific, stdenv, template-haskell, text

Same as with the other files.
