From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hysteria: init at 1.1.0
Date: Sun, 07 Aug 2022 12:27:32 +0000
Message-ID: <184591.rc939659771@nixpkgs.nixlore.dev>
In-Reply-To: <184591.patch.17819194f7e2@nixpkgs.nixlore.dev>
References: <184591@nixpkgs.nixlore.dev> <184591.patch.17819194f7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184591#discussion_r939659771
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hysteria/default.nix b/pkgs/tools/networking/hysteria/default.nix
> @@ -0,0 +1,29 @@
> +{ lib,
> +  fetchFromGitHub,
> +  buildGoModule,
> +}:

```suggestion
{ lib
, fetchFromGitHub
, buildGoModule
}:
```
