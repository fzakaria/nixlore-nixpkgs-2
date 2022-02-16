From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bingo: init at 0.5.2
Date: Wed, 16 Feb 2022 11:39:26 +0000
Message-ID: <160180.rc807844080@nixpkgs.nixlore.dev>
In-Reply-To: <160180.patch.aa5baf4dc304@nixpkgs.nixlore.dev>
References: <160180@nixpkgs.nixlore.dev> <160180.patch.aa5baf4dc304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160180#discussion_r807844080
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bingo/default.nix b/pkgs/development/tools/bingo/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    version = "v${version}";
> +  };
> +
> +  meta = with lib; {
> +    description = "Like `go get` but for Go tools! CI Automating versioning of Go binaries in a nested, isolated Go modules.";
> +    homepage = "https://github.com/bwplotka/bingo";
> +    license = licenses.asl20;
> +    platforms = platforms.linux ++ platforms.darwin;

Default for `buildGoModule`.
```suggestion
```
