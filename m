From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamster: init at 3.0.2
Date: Wed, 10 Jun 2020 13:25:37 +0000
Message-ID: <90051.rc438119275@nixpkgs.nixlore.dev>
In-Reply-To: <90051.r428049095@nixpkgs.nixlore.dev>
References: <90051@nixpkgs.nixlore.dev> <90051.r428049095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90051#discussion_r438119275
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hamster-time-tracker/default.nix b/pkgs/applications/misc/hamster-time-tracker/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, fetchzip, python3Packages, intltool, dbus-glib, glib, itstool

`dbus-glib` isn't used by the nix expression below.
