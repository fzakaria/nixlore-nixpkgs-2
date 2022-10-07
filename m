From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hecate: 0.0.1 -> unstable-2022-05-03
Date: Fri, 07 Oct 2022 08:45:36 +0000
Message-ID: <194852.rc989847812@nixpkgs.nixlore.dev>
In-Reply-To: <194852.patch.3bcc1359b247@nixpkgs.nixlore.dev>
References: <194852@nixpkgs.nixlore.dev> <194852.patch.3bcc1359b247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194852#discussion_r989847812
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/hecate/default.nix b/pkgs/applications/editors/hecate/default.nix
> @@ -1,19 +1,23 @@
> [...]
> +  vendorSha256 = "sha256-eyMrTrNarNCB3w8EOeJBmCbVxpMZy25sQ19icVARU1M=";
>  
> -  goDeps = ./deps.nix;
> +  ldflags = [ "-s" "-w" ];
> +
> +  preBuild = ''
> +    echo ${src.meta.homepage}
> +  '';

Is this some left-over? 

```suggestion
```
