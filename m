From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkit-nix: init at 0.0.1
Date: Mon, 20 Dec 2021 11:52:31 +0000
Message-ID: <151407.rc772303226@nixpkgs.nixlore.dev>
In-Reply-To: <151407.patch.58b4f1abe0d7@nixpkgs.nixlore.dev>
References: <151407@nixpkgs.nixlore.dev> <151407.patch.58b4f1abe0d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151407#discussion_r772303226
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/buildkit-nix/default.nix b/pkgs/applications/virtualization/buildkit-nix/default.nix
> @@ -0,0 +1,23 @@
> +{ buildGoModule, fetchFromGitHub, lib }:

>https://github.com/NixOS/nixpkgs/blob/master/doc/contributing/coding-conventions.chapter.md
>Arguments should be listed in the order they are used, with the exception of `lib`, which always goes first.

```suggestion
{ lib, buildGoModule, fetchFromGitHub }:
```
