From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Wed, 24 Mar 2021 11:15:41 +0000
Message-ID: <117447.rc600384217@nixpkgs.nixlore.dev>
In-Reply-To: <117447.patch.87070c714369@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev> <117447.patch.87070c714369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#discussion_r600384217
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/koka/default.nix b/pkgs/development/compilers/koka/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cp -a kklib $out/share/koka/v${version}
> +  '';
> +  doCheck = false;
> +  prePatch = "hpack";
> +  description = "Koka language compiler and interpreter";
> +  homepage = "https://github.com/koka-lang/koka";
> +  license = lib.licenses.asl20;
> +  maintainers = with lib.maintainers; [ siraben ];

Feel free to add me as well :)
