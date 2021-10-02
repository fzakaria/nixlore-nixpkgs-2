From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcat: init at unstable-2021-09-06
Date: Sat, 02 Oct 2021 22:46:26 +0000
Message-ID: <140202.rc720738136@nixpkgs.nixlore.dev>
In-Reply-To: <140202.patch.27c050932348@nixpkgs.nixlore.dev>
References: <140202@nixpkgs.nixlore.dev> <140202.patch.27c050932348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140202#discussion_r720738136
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/webcat/default.nix b/pkgs/tools/misc/webcat/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildGoModule, fetchgit }:
> +
> +buildGoModule rec {
> +  pname = "webcat";
> +  version = "unstable-20210906";

```suggestion
  version = "unstable-2021-09-06";
```
