From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Tue, 09 Nov 2021 15:14:19 +0000
Message-ID: <145205.rc745715102@nixpkgs.nixlore.dev>
In-Reply-To: <145205.patch.9480444dae9d@nixpkgs.nixlore.dev>
References: <145205@nixpkgs.nixlore.dev> <145205.patch.9480444dae9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145205#discussion_r745715102
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/maloader/default.nix b/pkgs/os-specific/darwin/maloader/default.nix
> @@ -1,7 +1,8 @@
>  { lib, stdenv, fetchgit, opencflite, clang, libcxx }:
>  
>  stdenv.mkDerivation {
> -  name = "maloader-0git";
> +  pname = "maloader";
> +  version = "unstable-0";

```suggestion
  version = "unstable-2014-02-25";
```
