From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: add optional seafdav service
Date: Mon, 31 Jan 2022 03:45:23 +0000
Message-ID: <152069.rc795324202@nixpkgs.nixlore.dev>
In-Reply-To: <152069.patch.929f49904548@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev> <152069.patch.929f49904548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069#discussion_r795324202
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafdav/default.nix b/pkgs/servers/seafdav/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, fetchFromGitHub, python3, makeWrapper }:

```suggestion
{ lib, fetchFromGitHub, python3 }:
```
