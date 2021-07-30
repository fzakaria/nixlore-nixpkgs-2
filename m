From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nomad_1_1: 1.1.2 -> 1.1.3, nomad_0_12: drop
Date: Fri, 30 Jul 2021 13:04:21 +0000
Message-ID: <131981.rc679908746@nixpkgs.nixlore.dev>
In-Reply-To: <131981.patch.c59201d8fbe2@nixpkgs.nixlore.dev>
References: <131981@nixpkgs.nixlore.dev> <131981.patch.c59201d8fbe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131981#discussion_r679908746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/genericModule.nix b/pkgs/applications/networking/cluster/nomad/genericModule.nix
> @@ -0,0 +1,60 @@
> [...]
> +      patchelf --add-needed "${nvidia_x11}/lib/libnvidia-ml.so" "$bin"
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.nomadproject.io/";
> +    description = "A Distributed, Highly Available, Datacenter-Aware Scheduler";
> +    platforms = platforms.unix;

```suggestion
```
default when using buildGoModule
