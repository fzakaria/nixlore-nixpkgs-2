From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ets: init at 0.2.1
Date: Wed, 19 Jan 2022 06:51:27 +0000
Message-ID: <155076.rc787393274@nixpkgs.nixlore.dev>
In-Reply-To: <155076.patch.8d2537a820cc@nixpkgs.nixlore.dev>
References: <155076@nixpkgs.nixlore.dev> <155076.patch.8d2537a820cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155076#discussion_r787393274
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ets/default.nix b/pkgs/tools/misc/ets/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub, fetchpatch, installShellFiles }:
```
