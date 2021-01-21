From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-buildx: init at 0.5.1
Date: Thu, 21 Jan 2021 08:25:15 +0000
Message-ID: <107302.rc561681897@nixpkgs.nixlore.dev>
In-Reply-To: <107302.patch.e431ff7e2efc@nixpkgs.nixlore.dev>
References: <107302@nixpkgs.nixlore.dev> <107302.patch.e431ff7e2efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107302#discussion_r561681897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/buildx.nix b/pkgs/applications/virtualization/docker/buildx.nix
> @@ -0,0 +1,26 @@
> [...]
> +    install -D $GOPATH/bin/buildx $out/libexec/docker/cli-plugins/docker-buildx
> +  '';
> +
> +  meta = with lib; {
> +    description = "Docker CLI plugin for extended build capabilities with BuildKit";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.ivan-babrou ];
> +    platforms = with platforms; linux ++ darwin;

```suggestion
```

buildGoModule already sets this to this exact value.
