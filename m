From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Wed, 08 Jun 2022 05:09:57 +0000
Message-ID: <170953.rc891923857@nixpkgs.nixlore.dev>
In-Reply-To: <170953.patch.8f7889ab3414@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.patch.8f7889ab3414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r891923857
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/backend.nix b/pkgs/servers/photoprism/backend.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # https://github.com/tensorflow/tensorflow/issues/43847
> +  CGO_LDFLAGS = "-fuse-ld=gold";
> +
> +  meta = with lib; {
> +    homepage = "https://photoprism.app";
> +    description = "Photoprism's backend";
> +    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    license = licenses.agpl3;

```suggestion
    license = licenses.agpl3Only;
```
