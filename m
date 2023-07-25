From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker-plugin-git: init at 2.1.0
Date: Tue, 25 Jul 2023 09:47:21 +0000
Message-ID: <245200.rc1273285037@nixpkgs.nixlore.dev>
In-Reply-To: <245200.patch.7c50cae0a367@nixpkgs.nixlore.dev>
References: <245200@nixpkgs.nixlore.dev> <245200.patch.7c50cae0a367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245200#discussion_r1273285037
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker-plugin-git/default.nix b/pkgs/development/tools/continuous-integration/woodpecker-plugin-git/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, buildGoModule, fetchFromGitHub, testers, woodpecker-plugin-git }:

```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
, testers
, woodpecker-plugin-git 
}:

```
