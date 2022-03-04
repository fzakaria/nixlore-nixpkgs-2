From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotktrix: init at 0.1.1
Date: Fri, 04 Mar 2022 13:58:12 +0000
Message-ID: <162571.rc819591077@nixpkgs.nixlore.dev>
In-Reply-To: <162571.patch.fbd9d49ba5f8@nixpkgs.nixlore.dev>
References: <162571@nixpkgs.nixlore.dev> <162571.patch.fbd9d49ba5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162571#discussion_r819591077
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gotktrix/default.nix b/pkgs/applications/networking/instant-messengers/gotktrix/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  buildInputs = [
> +    gtk4
> +    glib
> +    graphene
> +    gdk-pixbuf
> +    gobject-introspection
> +    gtk3

Isn't gtk4 alone enough?
