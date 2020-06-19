From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Fri, 19 Jun 2020 08:26:17 +0000
Message-ID: <91084.rc442705833@nixpkgs.nixlore.dev>
In-Reply-To: <91084.patch.fa8f2bf34f3f@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev> <91084.patch.fa8f2bf34f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#discussion_r442705833
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
> @@ -0,0 +1,250 @@
> [...]
> +
> +
> +# Some metadata for a layer
> +LayerInfo = namedtuple("LayerInfo", ["size", "checksum", "path", "paths"])
> +
> +
> +# Given a list of store paths 'paths', creates a layer add append it
> +# to tarfile 'tar'. Returns some a 'LayerInfo' for the layer.

> Returns some a 'LayerInfo'

Little mishap here. Maybe this could also be a docstring like i mentioned above.
