From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sun, 20 Sep 2020 17:21:19 +0000
Message-ID: <98316.rc491712710@nixpkgs.nixlore.dev>
In-Reply-To: <98316.rc491712024@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev> <98316.rc491712024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#discussion_r491712710
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -70,13 +71,6 @@ stdenv.mkDerivation rec {
>        url = "https://bug757142.bugzilla-attachments.gnome.org/attachment.cgi?id=344123";
>        sha256 = "0g6fhqcv8spfy3mfmxpyji93k8d4p4q4fz1v9a1c1cgcwkz41d7p";
>      })
> -
> -    # Fix path handling in pkg-config

Yep, that make backporting very easy. Opened https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/2605
