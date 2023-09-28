From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Thu, 28 Sep 2023 17:46:40 +0000
Message-ID: <256590.rc1340488459@nixpkgs.nixlore.dev>
In-Reply-To: <256590.patch.b8c9a8307126@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.patch.b8c9a8307126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1340488459
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -320,15 +325,24 @@ in
>                ln -s libSystem.tbd $out/lib/lib$name.tbd
>              done
>  
> -            ln -s ${bootstrapTools}/lib/*.o $out/lib

Just minimizing to what's necessary, right? :+1:
