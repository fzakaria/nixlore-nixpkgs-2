From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: patch for uname to show the correct arch on arm macos
Date: Tue, 21 Dec 2021 15:28:43 +0000
Message-ID: <151484.rc773231805@nixpkgs.nixlore.dev>
In-Reply-To: <151484.patch.f3b75348cf33@nixpkgs.nixlore.dev>
References: <151484@nixpkgs.nixlore.dev> <151484.patch.f3b75348cf33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151484#discussion_r773231805
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -33,6 +33,9 @@ stdenv.mkDerivation (rec {
>      ./fix-chmod-exit-code.patch
>      # Workaround for https://debbugs.gnu.org/cgi/bugreport.cgi?bug=51433
>      ./disable-seek-hole.patch
> +    # Workaround for https://debbugs.gnu.org/cgi/bugreport.cgi?bug=52330
> +    # This patch can be dropped after the next coreutils release + upgrade

Not a big deal (I'm happy to merge as is), I might have added something detailing the current version or the current date, just so people know when to remove this.
Like I said, not a big deal, happy to merge as is.
