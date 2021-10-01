From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neil: init at 0.0.13
Date: Fri, 01 Oct 2021 13:43:36 +0000
Message-ID: <139883.rc720259208@nixpkgs.nixlore.dev>
In-Reply-To: <139883.patch.1d5d0bb97ff8@nixpkgs.nixlore.dev>
References: <139883@nixpkgs.nixlore.dev> <139883.patch.1d5d0bb97ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139883#discussion_r720259208
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/neil/default.nix b/pkgs/development/tools/neil/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildPhase = null;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp neil $out/bin

maybe `install` could be better?
