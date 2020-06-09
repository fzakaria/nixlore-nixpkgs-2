From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add snappy dependency to leveldb.
Date: Tue, 09 Jun 2020 04:56:29 +0000
Message-ID: <89852.rc437137330@nixpkgs.nixlore.dev>
In-Reply-To: <89852.patch.e80c46110652@nixpkgs.nixlore.dev>
References: <89852@nixpkgs.nixlore.dev> <89852.patch.e80c46110652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89852#discussion_r437137330
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/leveldb/default.nix b/pkgs/development/libraries/leveldb/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, fixDarwinDylibNames }:
> +{ snappy, stdenv, fetchFromGitHub, fixDarwinDylibNames }:

```suggestion
{ stdenv, fetchFromGitHub, fixDarwinDylibNames, snappy }:
```
Usually we leave the stdenv/helpers first.
