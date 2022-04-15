From: "anticomputer" <anticomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] codeql: 2.8.2 -> 2.8.5
Date: Fri, 15 Apr 2022 14:12:09 +0000
Message-ID: <168571.rc851292331@nixpkgs.nixlore.dev>
In-Reply-To: <168571.rc851045516@nixpkgs.nixlore.dev>
References: <168571@nixpkgs.nixlore.dev> <168571.rc851045516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168571#discussion_r851292331
X-GitHub-Login: anticomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
> @@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
>      jdk11
>      stdenv.cc.cc.lib
>      curl
> +    lttng-ust

Fair callout. I'm in convo with the maintainers, will share back a public issue when it is available, will remove the extra dependency for now.
