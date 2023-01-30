From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 03:47:58 +0000
Message-ID: <213222.rc1090151112@nixpkgs.nixlore.dev>
In-Reply-To: <213222.patch.002982fbc90e@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.patch.002982fbc90e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090151112
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplesat/default.nix b/pkgs/development/python-modules/simplesat/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, six
> +, okonomiyaki
> +}:
> +
> +let
> +
> +  versionFile = writeText "simplesat_ver" ''
> +    # THIS FILE IS GENERATED FROM SETUP_EXT

Can you add command if someone need to regenerate this ?
