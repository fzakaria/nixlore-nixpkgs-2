From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysz: init at 1.2.2
Date: Mon, 20 Sep 2021 19:07:22 +0000
Message-ID: <138507.rc712439752@nixpkgs.nixlore.dev>
In-Reply-To: <138507.patch.35b3dce8f593@nixpkgs.nixlore.dev>
References: <138507@nixpkgs.nixlore.dev> <138507.patch.35b3dce8f593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138507#discussion_r712439752
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sysz/default.nix b/pkgs/tools/misc/sysz/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenvNoCC,  fetchFromGitHub, lib, makeWrapper, bash, gawk, fzf }:

```suggestion
{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper, fzf, gawk }:
```
