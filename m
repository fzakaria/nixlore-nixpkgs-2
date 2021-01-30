From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: 2.3 -> 3.7
Date: Sat, 30 Jan 2021 15:59:42 +0000
Message-ID: <111295.rc567264430@nixpkgs.nixlore.dev>
In-Reply-To: <111295.patch.a98090337f7c@nixpkgs.nixlore.dev>
References: <111295@nixpkgs.nixlore.dev> <111295.patch.a98090337f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111295#discussion_r567264430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zinit/default.nix b/pkgs/shells/zsh/zinit/default.nix
> @@ -1,12 +1,12 @@
>  { stdenvNoCC, lib, fetchFromGitHub, installShellFiles }:
>  stdenvNoCC.mkDerivation rec {

```suggestion
{ stdenvNoCC, lib, fetchFromGitHub, installShellFiles }:

stdenvNoCC.mkDerivation rec {
```
