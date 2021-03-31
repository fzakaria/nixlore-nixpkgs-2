From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatotray: init at 3.3
Date: Wed, 31 Mar 2021 17:34:39 +0000
Message-ID: <117224.rc605092030@nixpkgs.nixlore.dev>
In-Reply-To: <117224.rc598721885@nixpkgs.nixlore.dev>
References: <117224@nixpkgs.nixlore.dev> <117224.rc598721885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117224#discussion_r605092030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gatotray/default.nix b/pkgs/tools/system/gatotray/default.nix
> @@ -0,0 +1,59 @@
> [...]
> + }
> +EOF
> +  '';
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ gdk_pixbuf gtk2 ];
> +
> +  dontConfigure = true;

If there is no configure script this phase should do nothing and can just be left enabled.
