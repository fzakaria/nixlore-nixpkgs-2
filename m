From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qwt: 6.1 -> 6.2
Date: Wed, 23 Mar 2022 19:45:11 +0000
Message-ID: <165335.rc833662265@nixpkgs.nixlore.dev>
In-Reply-To: <165335.rc832779971@nixpkgs.nixlore.dev>
References: <165335@nixpkgs.nixlore.dev> <165335.rc832779971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165335#discussion_r833662265
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qwt/6_1.nix b/pkgs/development/libraries/qwt/6_1.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  dontWrapQtApps = true;
> +
> +  meta = with lib; {
> +    description = "Qt widgets for technical applications";
> +    homepage = "http://qwt.sourceforge.net/";
> +    # LGPL 2.1 plus a few exceptions (more liberal)
> +    license = lib.licenses.qwt;

Pushed with latest commit. Still running nixpkgs-review to make sure I caught all the derivations that are still stuck on 6.1.
