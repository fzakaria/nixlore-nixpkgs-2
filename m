From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntb: init at 1.4.6
Date: Wed, 20 Sep 2023 10:05:47 +0000
Message-ID: <255854.rc1331391333@nixpkgs.nixlore.dev>
In-Reply-To: <255854.patch.9a7569ceb49e@nixpkgs.nixlore.dev>
References: <255854@nixpkgs.nixlore.dev> <255854.patch.9a7569ceb49e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255854#discussion_r1331391333
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cntb/package.nix b/pkgs/by-name/cn/cntb/package.nix
> @@ -0,0 +1,30 @@
> +{ buildGoModule
> +, lib
> +, fetchFromGitHub
> +, stdenv
> +, ...

`callPackage` doesn't need `...`.

```suggestion
```
