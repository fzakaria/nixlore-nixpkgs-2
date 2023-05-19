From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fiano: init at 1.2.0
Date: Fri, 19 May 2023 04:53:56 +0000
Message-ID: <232715.rc1198542390@nixpkgs.nixlore.dev>
In-Reply-To: <232715.patch.e8d796f8abcb@nixpkgs.nixlore.dev>
References: <232715@nixpkgs.nixlore.dev> <232715.patch.e8d796f8abcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232715#discussion_r1198542390
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fiano/default.nix b/pkgs/tools/misc/fiano/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +buildGoModule rec {

```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
}:

buildGoModule rec {
```
One parameter per line is preferred.
