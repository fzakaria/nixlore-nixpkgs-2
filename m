From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris-unwrapped: 0.5.5 -> 0.5.6, fix dialouge crashing bug
Date: Thu, 25 Jun 2020 14:36:27 +0000
Message-ID: <91466.rc445607317@nixpkgs.nixlore.dev>
In-Reply-To: <91466.patch.25c970554ae4@nixpkgs.nixlore.dev>
References: <91466@nixpkgs.nixlore.dev> <91466.patch.25c970554ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91466#discussion_r445607317
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -1,9 +1,42 @@
>  { buildPythonApplication, lib, fetchFromGitHub, fetchpatch
> -, wrapGAppsHook, gobject-introspection, glib-networking, gnome-desktop, libnotify, libgnome-keyring, pango

I like the sorting & formatting
