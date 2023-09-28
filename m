From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badlion-client: init at 3.15.0
Date: Thu, 28 Sep 2023 13:05:07 +0000
Message-ID: <255703.rc1340122032@nixpkgs.nixlore.dev>
In-Reply-To: <255703.patch.778f5353045c@nixpkgs.nixlore.dev>
References: <255703@nixpkgs.nixlore.dev> <255703.patch.778f5353045c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255703#discussion_r1340122032
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/badlion-client/default.nix b/pkgs/games/badlion-client/default.nix
> @@ -0,0 +1,32 @@
> +{ appimageTools, fetchurl, lib }:

A general custom is to always have `lib` first, and then having things in the order of appearance in the code. So here, that would be:
```suggestion
{ lib, fetchurl, appimageTools }:
```
