From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't clobber useArray and type in {prepend,append}ToVar
Date: Wed, 18 Jan 2023 14:34:06 +0000
Message-ID: <211323.rc1073616478@nixpkgs.nixlore.dev>
In-Reply-To: <211323.rc1073065103@nixpkgs.nixlore.dev>
References: <211323@nixpkgs.nixlore.dev> <211323.rc1073065103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211323#discussion_r1073616478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -206,8 +206,8 @@ addToSearchPath() {
>  # syntax when they switch to setting __structuredAttrs = true.
>  prependToVar() {
>      local -n nameref="$1"
> +    local useArray type

Syntax highlighting thinks this is the type builtin
