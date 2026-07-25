From: "Craig-Macomber" <Craig-Macomber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustup with NixOS causes an cc linker error
Date: Sat, 25 Jul 2026 19:13:41 +0000
Message-ID: <103642.c5080199797@nixpkgs.nixlore.dev>
In-Reply-To: <103642@nixpkgs.nixlore.dev>
References: <103642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103642#issuecomment-5080199797
X-GitHub-Login: Craig-Macomber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Below was enough for me to fix this issue
> 
>   environment.systemPackages = with pkgs; [
>     rustup
>     gcc
>     ...
>   ];

Worked for me using `clang` as well. Since rustc is implemented using llvm, I figured I might as well try it instead.
