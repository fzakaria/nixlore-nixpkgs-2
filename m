From: "RonjaPonja" <RonjaPonja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: patch for uname to show the correct arch on arm macos
Date: Tue, 21 Dec 2021 15:20:11 +0000
Message-ID: <151484.rc773224509@nixpkgs.nixlore.dev>
In-Reply-To: <151484.rc773204065@nixpkgs.nixlore.dev>
References: <151484@nixpkgs.nixlore.dev> <151484.rc773204065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151484#discussion_r773224509
X-GitHub-Login: RonjaPonja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -33,6 +33,8 @@ stdenv.mkDerivation (rec {
>      ./fix-chmod-exit-code.patch
>      # Workaround for https://debbugs.gnu.org/cgi/bugreport.cgi?bug=51433
>      ./disable-seek-hole.patch
> +    # Workaround for https://debbugs.gnu.org/cgi/bugreport.cgi?bug=52330

Done, though I didn't specify the version number as that information is not decided yet.
