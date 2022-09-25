From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 1.10.0 -> 1.12.1
Date: Sun, 25 Sep 2022 00:29:55 +0000
Message-ID: <190913.rc979334673@nixpkgs.nixlore.dev>
In-Reply-To: <190913.rc979321292@nixpkgs.nixlore.dev>
References: <190913@nixpkgs.nixlore.dev> <190913.rc979321292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190913#discussion_r979334673
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libtorch/binary-hashes.nix b/pkgs/development/libraries/science/math/libtorch/binary-hashes.nix
> @@ -16,4 +16,21 @@ version : builtins.getAttr version {
>        hash = "sha256-jPylK4j0V8SEQ8cZU+O22P7kQ28wanIB0GkBzRGyTj8=";
>      };
>    };

Sorry for inadequate checks. I should remove the argument of version in binary-hashes.nix.
