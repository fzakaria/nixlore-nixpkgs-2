From: "gridbugs" <gridbugs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init bsnes hd
Date: Fri, 23 Jul 2021 12:11:40 +0000
Message-ID: <130166.rc675517316@nixpkgs.nixlore.dev>
In-Reply-To: <130166.rc674719693@nixpkgs.nixlore.dev>
References: <130166@nixpkgs.nixlore.dev> <130166.rc674719693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130166#discussion_r675517316
X-GitHub-Login: gridbugs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/bsnes-hd/default.nix b/pkgs/misc/emulators/bsnes-hd/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make -C bsnes install prefix=$out
> +    runHook postInstall
> +  '';

Fixed and squashed
