From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions.vadimcn.vscode-lldb: 1.5.3 -> 1.6.1 and refactor
Date: Sun, 25 Oct 2020 18:21:38 +0000
Message-ID: <101179.rc511631070@nixpkgs.nixlore.dev>
In-Reply-To: <101179.rc511603986@nixpkgs.nixlore.dev>
References: <101179@nixpkgs.nixlore.dev> <101179.rc511603986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101179#discussion_r511631070
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/lldb/default.nix b/pkgs/misc/vscode-extensions/vscode-lldb/lldb/default.nix
> @@ -0,0 +1,56 @@
> +{ stdenv, fetchFromGitHub, llvmPackages_8, cmake, python3, swig, libedit, breakpointHook }:
> +
> +let
> +  version = "2018-12-06";
> +  rev = "7f0cd38dae5cd77ac58adf97896ac0f41af759fc";
> +  sha256 = "1z45wz0cfghirp2pwj6q8yqzpaafx5m7h206aj1wnqqb1k7qvwx4";
> +
> +  inherit (llvmPackages_8) llvm clang-unwrapped;

I added a comment about this.

https://github.com/NixOS/nixpkgs/blob/083c45e5c465b21d168eb58679c4f0bcc7cd7879/pkgs/misc/vscode-extensions/vscode-lldb/lldb/default.nix#L8-L10
