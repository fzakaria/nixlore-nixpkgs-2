From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baikal: init at 0.9.3
Date: Mon, 02 Oct 2023 02:38:41 +0000
Message-ID: <257455.rc1342243301@nixpkgs.nixlore.dev>
In-Reply-To: <257455.patch.04fce840a052@nixpkgs.nixlore.dev>
References: <257455@nixpkgs.nixlore.dev> <257455.patch.04fce840a052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257455#discussion_r1342243301
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baikal/package.nix b/pkgs/by-name/ba/baikal/package.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, php
> +, fetchFromGitHub
> +}:
> +
> +php.buildComposerProject (finalAttrs: {
> +  pname = "php-app";

```suggestion
  pname = "baikal";
```
