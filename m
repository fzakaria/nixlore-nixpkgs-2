From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Keyoxide web
Date: Tue, 27 Feb 2024 10:57:45 +0000
Message-ID: <200941.rc1504040682@nixpkgs.nixlore.dev>
In-Reply-To: <200941.patch.f6a25f94348b@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev> <200941.patch.f6a25f94348b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941#discussion_r1504040682
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/keyoxide-web/update.nix b/pkgs/servers/web-apps/keyoxide-web/update.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ,jq
> +  ,common-updater-scripts
> +  ,curl
> +  ,wget
> +  ,gnugrep
> +  ,yarn
> +  ,nix-prefetch
> +  ,prefetch-yarn-deps

```suggestion
lib
, writeShellScript
, coreutils
, jq
, common-updater-scripts
, curl
, wget
, gnugrep
, yarn
, nix-prefetch
, prefetch-yarn-deps
```
