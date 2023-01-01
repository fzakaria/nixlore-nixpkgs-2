From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nativeCheckInputs
Date: Sun, 01 Jan 2023 18:05:59 +0000
Message-ID: <206742.rc1059781160@nixpkgs.nixlore.dev>
In-Reply-To: <206742.patch.b7042dc36ab6@nixpkgs.nixlore.dev>
References: <206742@nixpkgs.nixlore.dev> <206742.patch.b7042dc36ab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206742#discussion_r1059781160
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
> @@ -21,7 +21,7 @@
>  
>  # Dependencies needed for running the checkPhase.
>  # These are added to buildInputs when doCheck = true.

This should probably refer to `nativeBuildInputs` now.
