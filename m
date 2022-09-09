From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Tree-sitter: rewrite update script partially in python
Date: Fri, 09 Sep 2022 21:38:29 +0000
Message-ID: <190083.rc967499338@nixpkgs.nixlore.dev>
In-Reply-To: <190083.patch.0e96d5e80ccc@nixpkgs.nixlore.dev>
References: <190083@nixpkgs.nixlore.dev> <190083.patch.0e96d5e80ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190083#discussion_r967499338
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
> @@ -392,89 +395,83 @@ let
>    # TODO
>    urlEscape = x: x;

Unused.
