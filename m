From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Sun, 21 Jun 2020 20:27:20 +0000
Message-ID: <91084.c647177556@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#issuecomment-647177556
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> […] However, it might be useful to mention the new `streamLayeredImage` function alongside with commands like:
> 
> ```
> $(nix-build) | docker load
> $(nix-build) | gzip --fast | skopeo copy docker-archive:/dev/stdin docker://some_docker_registry/myimage:tag
> ```
> 
> since they avoid realizing the image tarball in the Nix store, which is desirable in some cases.

Ack :+1: That'd be really nice :-)
