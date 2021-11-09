From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_GNOME_Updates_(Mainly_41.0_=E2=86=92_41.1)?=
Date: Tue, 09 Nov 2021 16:09:08 +0000
Message-ID: <145211.rc745772561@nixpkgs.nixlore.dev>
In-Reply-To: <145211.patch.b8f9005a904a@nixpkgs.nixlore.dev>
References: <145211@nixpkgs.nixlore.dev> <145211.patch.b8f9005a904a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145211#discussion_r745772561
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -31,27 +31,20 @@
> [...]
>    patches = [
>      (substituteAll {
>        src = ./fix-paths.patch;
>        inherit asciidoc;
>      })
> -  ] ++ lib.optionals (stdenv.hostPlatform.isi686) [
> -    # Upstream: https://gitlab.gnome.org/GNOME/tracker/-/issues/332
> -    (fetchpatch {

Should also remove fetchpatch from inputs.
