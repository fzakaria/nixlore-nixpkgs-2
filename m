From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsautocomplete: init at 0.58.2
Date: Sat, 24 Dec 2022 02:35:06 +0000
Message-ID: <206407.rc1056717186@nixpkgs.nixlore.dev>
In-Reply-To: <206407.rc1056712417@nixpkgs.nixlore.dev>
References: <206407@nixpkgs.nixlore.dev> <206407.rc1056712417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206407#discussion_r1056717186
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fsautocomplete/default.nix b/pkgs/development/tools/fsautocomplete/default.nix
> @@ -0,0 +1,53 @@
> +{ buildDotnetModule, mkNugetDeps, emptyFile, lib, dotnet-sdk }:
> +let
> +  fsautocomplete = buildDotnetModule rec {
> +    pname = "fsautocomplete";
> +    version = "0.58.2";
> +    src = emptyFile;

Thanks. Fixed all issues you've mentioned.
