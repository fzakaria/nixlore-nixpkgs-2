From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Wed, 20 Sep 2023 18:42:05 +0000
Message-ID: <256153.rc1332041241@nixpkgs.nixlore.dev>
In-Reply-To: <256153.rc1331936864@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev> <256153.rc1331936864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#discussion_r1332041241
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshellwrapper/default.nix b/pkgs/build-support/mkshellwrapper/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +, lib
> +, writeText
> +, coreutils
> +}:
> +
> +# This function creates a wrapper script that runs a command in a shell context.
> +{ # The shell that will execute the wrapper script
> +  shell ? bashInteractive + "/bin/bash"

TBH I don't know but it's customizable
