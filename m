From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bedops: init 2.4.39
Date: Tue, 16 Mar 2021 23:47:45 +0000
Message-ID: <108433.rc595615601@nixpkgs.nixlore.dev>
In-Reply-To: <108433.patch.ed92157b900b@nixpkgs.nixlore.dev>
References: <108433@nixpkgs.nixlore.dev> <108433.patch.ed92157b900b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108433#discussion_r595615601
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bedops/default.nix b/pkgs/applications/science/biology/bedops/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  postFixup = ''
> +    for f in $out/bin/* ; do
> +      wrapProgram $f --prefix PATH : "$out/bin"
> +    done
> +  '';
> +
> +  meta = with stdenv.lib; {

 ["trace: Warning: `stdenv.lib` is deprecated and will be removed in the next release. Please use `lib` instead. For more information see https://github.com/NixOS/nixpkgs/issues/108938", "trace: Warning: `stdenv.lib` is deprecated and will be removed in the next release. Please use `lib` instead. For more information see https://github.com/NixOS/nixpkgs/issues/108938", "trace: Warning: `stdenv.lib` is deprecated and will be removed in the next release. Please use `lib` instead. For more information see https://github.com/NixOS/nixpkgs/issues/108938"]
