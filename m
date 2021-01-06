From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_16: init at 1.16
Date: Wed, 06 Jan 2021 07:39:52 +0000
Message-ID: <107937.rc552415003@nixpkgs.nixlore.dev>
In-Reply-To: <107937.rc550717953@nixpkgs.nixlore.dev>
References: <107937@nixpkgs.nixlore.dev> <107937.rc550717953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107937#discussion_r552415003
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.16.nix b/pkgs/development/compilers/go/1.16.nix
> @@ -0,0 +1,260 @@
> [...]
> +    ln -s $GOROOT_FINAL/bin $out/bin
> +    runHook postInstall
> +  '';
> +
> +  disallowedReferences = [ goBootstrap ];
> +
> +  meta = with stdenv.lib; {
> +    branch = "1.15";

Done
