From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-doc: init at 0.3.3
Date: Tue, 11 Aug 2020 16:20:37 +0000
Message-ID: <95161.rc468704776@nixpkgs.nixlore.dev>
In-Reply-To: <95161.patch.5b494c6355c1@nixpkgs.nixlore.dev>
References: <95161@nixpkgs.nixlore.dev> <95161.patch.5b494c6355c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95161#discussion_r468704776
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-doc/default.nix b/pkgs/tools/package-management/nix-doc/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildInputs = with pkgs; [ boost nix ];
> +
> +  nativeBuildInputs = with pkgs; [ pkg-config ];
> +
> +  cargoSha256 = "1xz3qngs8p0s62dq4d46c01z3k1vvgg856767g56b13c38pzfh28";
> +
> +  meta = with stdenv.lib; {
> +    description = "An interactive Nix documentation tool providing a CLI for function search and a Nix plugin for docs in the REPL";

```suggestion
    description = "An interactive Nix documentation tool";
    longDescription = "An interactive Nix documentation tool providing a CLI for function search and a Nix plugin for docs in the REPL";
```
