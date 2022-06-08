From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Wed, 08 Jun 2022 14:59:39 +0000
Message-ID: <170953.rc892497256@nixpkgs.nixlore.dev>
In-Reply-To: <170953.rc891930455@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.rc891930455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r892497256
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/default.nix b/pkgs/servers/photoprism/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  inherit pname version;
> +
> +  buildInputs = [
> +    darktable
> +    rawtherapee
> +    ffmpeg
> +    libheif
> +    exiftool

Those are all runtime deps. Should we make a wrapper instead?
