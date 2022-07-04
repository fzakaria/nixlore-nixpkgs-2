From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Mon, 04 Jul 2022 20:17:06 +0000
Message-ID: <179822.rc913253366@nixpkgs.nixlore.dev>
In-Reply-To: <179822.patch.78c990c41186@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev> <179822.patch.78c990c41186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#discussion_r913253366
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
> @@ -0,0 +1,127 @@
> [...]
> +    "--enable-optimize"
> +    "--enable-readline"
> +    "--enable-release"
> +    "--enable-shared-js"
> +    "--disable-debug"
> +    "--disable-jemalloc"
> +    "--disable-strip"
> +    "--disable-tests"

These three were not enabled in 78:

```
    "--disable-debug"
    "--disable-strip"
    "--disable-tests"
```
