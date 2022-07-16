From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Sat, 16 Jul 2022 23:07:24 +0000
Message-ID: <179822.rc922740639@nixpkgs.nixlore.dev>
In-Reply-To: <179822.rc918040033@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev> <179822.rc918040033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#discussion_r922740639
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
> @@ -0,0 +1,184 @@
> [...]
> +, pkg-config
> +, python3
> +, python39
> +, rustc
> +, which
> +, zip
> +, autoconf213
> +, yasm

@lostnet it is used only at 78 ;)
