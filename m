From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pretendard: init at 1.3.0
Date: Mon, 16 May 2022 20:40:21 +0000
Message-ID: <173281.rc874138272@nixpkgs.nixlore.dev>
In-Reply-To: <173281.patch.1716bdd63ffd@nixpkgs.nixlore.dev>
References: <173281@nixpkgs.nixlore.dev> <173281.patch.1716bdd63ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173281#discussion_r874138272
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/pretendard/default.nix b/pkgs/data/fonts/pretendard/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, lib, fetchzip }:

```suggestion
{ lib, fetchzip }:
```
