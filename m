From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Tue, 20 Oct 2020 19:16:26 +0000
Message-ID: <98915.rc508777890@nixpkgs.nixlore.dev>
In-Reply-To: <98915.patch.1a65c5df5f98@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev> <98915.patch.1a65c5df5f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#discussion_r508777890
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -88,6 +88,33 @@ let
>      "$out/bin/python"
>    else pythonForBuild.interpreter;
>  
> +  sysconfigdataHook = with stdenv.hostPlatform; let

I'd appreciate a comment here explaining briefly what sysconfig is, what this hook does and why.
