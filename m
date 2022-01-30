From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] followup remove updatewalker
Date: Sun, 30 Jan 2022 22:25:17 +0000
Message-ID: <157452.rc795260293@nixpkgs.nixlore.dev>
In-Reply-To: <157452.patch.70ee11557182@nixpkgs.nixlore.dev>
References: <157452@nixpkgs.nixlore.dev> <157452.patch.70ee11557182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157452#discussion_r795260293
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/from-quicklisp/barebones-quicklisp-expression.sh b/pkgs/development/lisp-modules/from-quicklisp/barebones-quicklisp-expression.sh
> @@ -51,7 +51,7 @@ url="${ql_src##* }"
>  [ "$ql_src_type" = github ] && {
>    ql_src_type=git
>    url="https://github.com/$url";
> -  version="$("$(dirname "$0")/../../../build-support/upstream-updater/urls-from-page.sh" "$url/releases/" | grep /tag/ | head -n 1 | xargs -l1 basename)"

It's used a few times in this file, each one needs to be updated.
