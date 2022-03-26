From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.opensfm: refactor after upstreaming cmake patch
Date: Sat, 26 Mar 2022 14:39:44 +0000
Message-ID: <163584.rc835771975@nixpkgs.nixlore.dev>
In-Reply-To: <163584.rc835764871@nixpkgs.nixlore.dev>
References: <163584@nixpkgs.nixlore.dev> <163584.rc835764871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163584#discussion_r835771975
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -121,6 +117,7 @@ buildPythonPackage rec {
>    meta = {
>      maintainers = [ lib.maintainers.SomeoneSerge ];
>      license = lib.licenses.bsd2;
> +    changelog = "${src.meta.homepage}/blob/${src.rev}/CHANGELOG.md";

How is it any better if it's already using `src.rev`?
