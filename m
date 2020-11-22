From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pgweb, a light and fast web-based PostgreSQL database browser
Date: Sun, 22 Nov 2020 15:19:20 +0000
Message-ID: <104597.rc528349888@nixpkgs.nixlore.dev>
In-Reply-To: <104597.patch.2ea951480d62@nixpkgs.nixlore.dev>
References: <104597@nixpkgs.nixlore.dev> <104597.patch.2ea951480d62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104597#discussion_r528349888
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/pgweb/default.nix b/pkgs/development/tools/database/pgweb/default.nix
> @@ -0,0 +1,15 @@
> +{ buildGoPackage, fetchFromGitHub, ... }:

```suggestion
{ buildGoPackage, fetchFromGitHub }:
```

You don't need ellipsis here.
