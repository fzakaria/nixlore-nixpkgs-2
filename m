From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CODEOWNERS: maintainers for `dockerTools`
Date: Wed, 04 Nov 2020 11:21:03 +0000
Message-ID: <102749.rc517273719@nixpkgs.nixlore.dev>
In-Reply-To: <102749.patch.bbcf9763cf83@nixpkgs.nixlore.dev>
References: <102749@nixpkgs.nixlore.dev> <102749.patch.bbcf9763cf83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102749#discussion_r517273719
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -206,6 +206,12 @@
>  /nixos/tests/cri-o.nix                       @NixOS/podman @zowoq
>  /nixos/tests/podman.nix                      @NixOS/podman @zowoq
>  
> +# Docker tools
> +/pkgs/build-support/docker
> +/nixos/tests/docker-tools-overlay.nix
> +/nixos/tests/docker-tools.nix
> +/doc/builders/images/dockertools.xml

:+1: 

```suggestion
/pkgs/build-support/docker                   @roberth
/nixos/tests/docker-tools-overlay.nix        @roberth
/nixos/tests/docker-tools.nix                @roberth
/doc/builders/images/dockertools.xml         @roberth
```
