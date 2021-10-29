From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Fri, 29 Oct 2021 19:30:21 +0000
Message-ID: <142850.rc739485038@nixpkgs.nixlore.dev>
In-Reply-To: <142850.rc735603437@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.rc735603437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r739485038
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  unpackPhase = ''
> +    cat $src | gzip -d > scala-cli
> +  '';
> +
> +  nativeBuildInputs = [
> +    zlib
> +    stdenv.cc.cc

oh. I'll update that, then
