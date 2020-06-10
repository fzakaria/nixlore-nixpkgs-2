From: "silviogutierrez" <silviogutierrez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Wed, 10 Jun 2020 02:36:28 +0000
Message-ID: <89493.rc437827011@nixpkgs.nixlore.dev>
In-Reply-To: <89493.rc435589895@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev> <89493.rc435589895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#discussion_r437827011
X-GitHub-Login: silviogutierrez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wait-for-it/default.nix b/pkgs/tools/networking/wait-for-it/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = "wait-for-it";
> +    rev = "c096cface5fbd9f2d6b037391dfecae6fde1362e";
> +    sha256 = "1k1il4bk8l2jmfrrcklznc8nbm69qrjgxm20l02k01vhv2m2jc85";
> +  };
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ./wait-for-it.sh $out/bin
> +  '';

@jtojnar : done. Out of curiosity, I could find virtually no documentation on the `install` function/procedure here: https://nixos.org/nixpkgs/manual/

What does it do? Any links would be super helpful.
