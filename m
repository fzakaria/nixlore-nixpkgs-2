From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagutil: init at 3.1
Date: Sun, 15 Aug 2021 08:00:03 +0000
Message-ID: <134117.rc689048744@nixpkgs.nixlore.dev>
In-Reply-To: <134117.patch.be20f5161153@nixpkgs.nixlore.dev>
References: <134117@nixpkgs.nixlore.dev> <134117.patch.be20f5161153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134117#discussion_r689048744
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tagutil/default.nix b/pkgs/applications/audio/tagutil/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libvorbis
> +    libyaml
> +    jansson
> +    taglib
> +    zlib

Would adding [`flac`](https://search.nixos.org/packages?channel=unstable&show=flac&from=0&size=50&sort=relevance&query=flac) enable support for this format?
