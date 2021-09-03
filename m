From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Fri, 03 Sep 2021 07:39:53 +0000
Message-ID: <136489.rc701668004@nixpkgs.nixlore.dev>
In-Reply-To: <136489.r745813316@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.r745813316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r701668004
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/build-nim-package/builder.nim b/pkgs/development/nim-packages/build-nim-package/builder.nim
> @@ -0,0 +1,170 @@
> +## Custom Nim builder for Nixpkgs.
> +
> +# Hell is other people's tools.
> +
> +import std/[os, osproc, parseutils, sequtils, streams, strutils]
> +
> +proc findNimbleFile(): string =
> +  ## Copied from Nimble.

Maybe we could precise that Nimble is BSD-licensed (I believe)?
