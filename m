From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatotray: init at 3.3
Date: Mon, 22 Mar 2021 13:57:42 +0000
Message-ID: <117224.rc598738134@nixpkgs.nixlore.dev>
In-Reply-To: <117224.rc598721885@nixpkgs.nixlore.dev>
References: <117224@nixpkgs.nixlore.dev> <117224.rc598721885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117224#discussion_r598738134
X-GitHub-Login: timor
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

There is no configure script.
