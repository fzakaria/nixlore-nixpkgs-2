From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_16: init at 1.16
Date: Mon, 11 Jan 2021 06:50:20 +0000
Message-ID: <107937.rc554805533@nixpkgs.nixlore.dev>
In-Reply-To: <107937.patch.d203aa458c88@nixpkgs.nixlore.dev>
References: <107937@nixpkgs.nixlore.dev> <107937.patch.d203aa458c88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107937#discussion_r554805533
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.16.nix b/pkgs/development/compilers/go/1.16.nix
> @@ -0,0 +1,259 @@
> [...]
> +    ln -s $GOROOT_FINAL/bin $out/bin
> +    runHook postInstall
> +  '';
> +
> +  disallowedReferences = [ goBootstrap ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://golang.org/";

We removed `meta.branch` in https://github.com/NixOS/nixpkgs/pull/108893.
