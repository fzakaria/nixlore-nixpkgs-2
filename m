From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pawn: init at 4.0.5749
Date: Mon, 18 Jan 2021 18:50:40 +0000
Message-ID: <100531.rc559748246@nixpkgs.nixlore.dev>
In-Reply-To: <100531.patch.e166eb60cd86@nixpkgs.nixlore.dev>
References: <100531@nixpkgs.nixlore.dev> <100531.patch.e166eb60cd86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100531#discussion_r559748246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pawn/default.nix b/pkgs/development/compilers/pawn/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    cp pawndisasm $out/bin
> +    cp pawndbg $out/bin
> +    cp pawnrun $out/bin
> +    mkdir -p $out/lib
> +    cp *.so $out/lib
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
