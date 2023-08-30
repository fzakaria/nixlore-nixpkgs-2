From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio: expose config.h used in the build
Date: Wed, 30 Aug 2023 00:25:12 +0000
Message-ID: <252235.rc1309473206@nixpkgs.nixlore.dev>
In-Reply-To: <252235.patch.eb1266e756fa@nixpkgs.nixlore.dev>
References: <252235@nixpkgs.nixlore.dev> <252235.patch.eb1266e756fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252235#discussion_r1309473206
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
>      ./0007-Fix-link-args-on-darwin.patch
>    ];
>  
> -  outputs = [ "out" "dev" ];
> +  outputs = [ "out" "dev" "config" ];

```suggestion
  outputs = [ "out" "dev" "config-header" ];
```

I think this would be better
