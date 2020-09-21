From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Mon, 21 Sep 2020 09:16:45 +0000
Message-ID: <98316.rc491896812@nixpkgs.nixlore.dev>
In-Reply-To: <98316.patch.493fa5224969@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev> <98316.patch.493fa5224969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#discussion_r491896812
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-session/fix-paths.patch b/pkgs/desktops/gnome-3/core/gnome-session/fix-paths.patch
> @@ -12,24 +14,24 @@
>  +   ! (echo "$SHELL" | @grep@ -q "nologin"); then
>     if [ "$1" != '-l' ]; then
>  -    exec bash -c "exec -l '$SHELL' -c '$0 -l $*'"
> -+    # Make sure the shell actually sets up the environment
> ++    # Make sure the shell actually setup up the environment

huh?
