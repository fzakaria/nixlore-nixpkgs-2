From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongocxx: init at 3.8.0
Date: Tue, 01 Aug 2023 15:42:49 +0000
Message-ID: <246425.rc1280831754@nixpkgs.nixlore.dev>
In-Reply-To: <246425.patch.abcc2729c966@nixpkgs.nixlore.dev>
References: <246425@nixpkgs.nixlore.dev> <246425.patch.abcc2729c966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246425#discussion_r1280831754
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mongocxx/default.nix b/pkgs/development/libraries/mongocxx/default.nix
> @@ -0,0 +1,52 @@
> +{ lib
> +, stdenv

A stylistic tip would be to change this to:
```suggestion
{ 
  lib
, stdenv
```

As that gives much nicer diffs. Else LGTM :+1:
