From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-crate-overrides: some more crates
Date: Wed, 27 Oct 2021 18:40:00 +0000
Message-ID: <143162.rc737747674@nixpkgs.nixlore.dev>
In-Reply-To: <143162.patch.5733c8245097@nixpkgs.nixlore.dev>
References: <143162@nixpkgs.nixlore.dev> <143162.patch.5733c8245097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143162#discussion_r737747674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
> @@ -12,6 +12,7 @@
>  , dbus-glib
>  , gdk-pixbuf
>  , cairo
> +, python2

@happysalada we no longer allow new usages of python2.
