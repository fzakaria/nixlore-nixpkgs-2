From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glow: install shell completions
Date: Mon, 25 Sep 2023 18:47:39 +0000
Message-ID: <257282.rc1336269308@nixpkgs.nixlore.dev>
In-Reply-To: <257282.patch.ea01d14608f9@nixpkgs.nixlore.dev>
References: <257282@nixpkgs.nixlore.dev> <257282.patch.ea01d14608f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257282#discussion_r1336269308
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/glow/default.nix b/pkgs/applications/editors/glow/default.nix
> @@ -1,6 +1,7 @@
>  { lib
>  , buildGoModule
>  , fetchFromGitHub
> +, installShellFiles

```suggestion
, installShellFiles
, stdenv
```
