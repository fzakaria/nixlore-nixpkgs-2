From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.interval: 4.1.1 -> 4.3.0
Date: Thu, 29 Jul 2021 09:51:53 +0000
Message-ID: <131818.rc679003322@nixpkgs.nixlore.dev>
In-Reply-To: <131818.rc678906339@nixpkgs.nixlore.dev>
References: <131818@nixpkgs.nixlore.dev> <131818.rc678906339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131818#discussion_r679003322
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/interval/default.nix b/pkgs/development/coq-modules/interval/default.nix
> @@ -1,25 +1,31 @@
> [...]
> +  release."4.2.0".sha256 = "sha256-SD5thgpirs3wmZBICjXGpoefg9AAXyExb5t8tz3iZhE=";
>    release."4.1.1".sha256 = "sha256-h2NJ6sZt1C/88v7W2xyuftEDoyRt3H6kqm5g2hc1aoU=";
>    release."4.0.0".sha256 = "1hhih6zmid610l6c8z3x4yzdzw9jniyjiknd1vpkyb2rxvqm3gzp";
>    release."3.4.2".sha256 = "07ngix32qarl3pjnm9d0vqc9fdrgm08gy7zp306hwxjyq7h1v7z0";
>    release."3.3.0".sha256 = "0lz2hgggzn4cvklvm8rpaxvwaryf37i8mzqajqgdxdbd8f12acsz";
>    releaseRev = v: "interval-${v}";
>  
> +  extraBuildInputs = with coq.ocamlPackages; [ ocamlbuild findlib ];

Because it compiles an OCaml program to run when plotting.
