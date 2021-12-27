From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra: init at 10.1.1
Date: Mon, 27 Dec 2021 23:14:55 +0000
Message-ID: <152021.rc775668952@nixpkgs.nixlore.dev>
In-Reply-To: <152021.rc775664575@nixpkgs.nixlore.dev>
References: <152021@nixpkgs.nixlore.dev> <152021.rc775664575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152021#discussion_r775668952
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    gradle unzip makeWrapper icoutils
> +  ] ++ lib.optional stdenv.isDarwin xcbuild;
> +
> +  dontStrip = true;
> +
> +  buildPhase = ''

Wow, thx a bunch for this, I definitely wouldn't have figured it out on my own X).
