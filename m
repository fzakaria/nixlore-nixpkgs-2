From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou.lv2: init at unstable-2020-07-31
Date: Mon, 01 Jun 2020 17:39:57 +0000
Message-ID: <89171.rc433385916@nixpkgs.nixlore.dev>
In-Reply-To: <89171.patch.f0e9e1b3a2cb@nixpkgs.nixlore.dev>
References: <89171@nixpkgs.nixlore.dev> <89171.patch.f0e9e1b3a2cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89171#discussion_r433385916
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/uhhyou.lv2/default.nix b/pkgs/applications/audio/uhhyou.lv2/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''
> +        mkdir -p $out/lib/lv2/
> +        mkdir -p $out/lib/lxvst/
> +        mkdir -p $out/bin
> +        cd bin
> +    ls

Make sure this comes out right.

```suggestion
         ls
```
