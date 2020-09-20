From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sun, 20 Sep 2020 17:14:02 +0000
Message-ID: <98316.rc491712047@nixpkgs.nixlore.dev>
In-Reply-To: <98316.rc491712024@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev> <98316.rc491712024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#discussion_r491712047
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

this fixes https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-695811478
