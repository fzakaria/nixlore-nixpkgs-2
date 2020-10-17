From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Sat, 17 Oct 2020 15:27:08 +0000
Message-ID: <98093.rc506953870@nixpkgs.nixlore.dev>
In-Reply-To: <98093.patch.27c87b0fa888@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.patch.27c87b0fa888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r506953870
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tr-patcher/default.nix b/pkgs/games/tr-patcher/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchurl, fetchzip, jre, makeWrapper }:

NIT
```suggestion
{ stdenv, fetchurl, fetchzip, jre, makeWrapper }:

```
