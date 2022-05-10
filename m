From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dbus: 1.12.20 -> 1.14.0
Date: Tue, 10 May 2022 18:57:44 +0000
Message-ID: <172367.rc869585617@nixpkgs.nixlore.dev>
In-Reply-To: <172367.patch.d538cef5a8d3@nixpkgs.nixlore.dev>
References: <172367@nixpkgs.nixlore.dev> <172367.patch.d538cef5a8d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172367#discussion_r869585617
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -8,42 +8,26 @@
> [...]
>    };
>  
>    patches = [
> -    # 'generate.consistent.ids=1' ensures reproducible docs, for further details see
> -    # http://docbook.sourceforge.net/release/xsl/current/doc/html/generate.consistent.ids.html
> -    # Also applied upstream in https://gitlab.freedesktop.org/dbus/dbus/-/merge_requests/189,
> -    # expected in version 1.14
> -    ./docs-reproducible-ids.patch

Remove this file as well.
