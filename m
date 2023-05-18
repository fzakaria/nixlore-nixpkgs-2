From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dra-cla: init at 2023-03-10
Date: Thu, 18 May 2023 14:20:57 +0000
Message-ID: <229504.rc1197890710@nixpkgs.nixlore.dev>
In-Reply-To: <229504.patch.63c4d4328d38@nixpkgs.nixlore.dev>
References: <229504@nixpkgs.nixlore.dev> <229504.patch.63c4d4328d38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229504#discussion_r1197890710
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dra-cla/default.nix b/pkgs/applications/video/dra-cla/default.nix
> @@ -0,0 +1,45 @@
> +{ fetchFromGitHub
> +, makeWrapper
> +, stdenvNoCC
> +, lib

> [Arguments should be listed in the order they are used, with the exception of `lib`, which always goes first.](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax)

```suggestion
{ lib
, stdenvNoCC
, fetchFromGitHub
, makeWrapper
```
