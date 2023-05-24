From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: remove dead code
Date: Wed, 24 May 2023 19:52:32 +0000
Message-ID: <233845.rc1204688619@nixpkgs.nixlore.dev>
In-Reply-To: <233845.rc1204686549@nixpkgs.nixlore.dev>
References: <233845@nixpkgs.nixlore.dev> <233845.rc1204686549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233845#discussion_r1204688619
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -2,14 +2,10 @@
> [...]
>  , src
> -, buildInputs ? []
>  , nativeBuildInputs ? []
>  , passthru ? {}
>  , patches ? []
>  
> -# Go linker flags, passed to go via -ldflags
> -, ldflags ? []

only at build time

https://github.com/NixOS/nixpkgs/blob/d30264c2691128adc261d7c9388033645f0e742b/pkgs/build-support/go/module.nix#L229
