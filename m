From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Mon, 04 Jul 2022 20:39:15 +0000
Message-ID: <179822.rc913259266@nixpkgs.nixlore.dev>
In-Reply-To: <179822.rc913254974@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev> <179822.rc913254974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#discussion_r913259266
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
> @@ -160,6 +174,6 @@ stdenv.mkDerivation (finalAttrs: rec {
>      homepage = "https://spidermonkey.dev/";
>      license = licenses.mpl20;
>      maintainers = with maintainers; [ abbradar lostnet catap ];
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;

@jtojnar yes, it does work for all versions. See included tests which was successfully executed by ofborg
