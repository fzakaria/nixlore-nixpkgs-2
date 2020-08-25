From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow alloy on Darwin
Date: Tue, 25 Aug 2020 16:22:04 +0000
Message-ID: <96216.rc476575383@nixpkgs.nixlore.dev>
In-Reply-To: <96216.rc476192035@nixpkgs.nixlore.dev>
References: <96216@nixpkgs.nixlore.dev> <96216.rc476192035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96216#discussion_r476575383
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
> @@ -44,7 +44,7 @@ let generic = { major, version, src }:
>        homepage = "http://alloytools.org/";
>        downloadPage = "http://alloytools.org/download.html";
>        license = licenses.mit;
> -      platforms = platforms.linux;
> +      platforms = platforms.unix;

Oops. Done.
