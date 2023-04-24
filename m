From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Mon, 24 Apr 2023 10:44:37 +0000
Message-ID: <227420.rc1175108096@nixpkgs.nixlore.dev>
In-Reply-To: <227420.rc1174461605@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.rc1174461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1175108096
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/prefetch.sh b/pkgs/development/python-modules/openai-triton/prefetch.sh
> @@ -0,0 +1,38 @@
> [...]
> +  echo "prefetching ${url}..."
> +  hash=$(nix hash to-sri --type sha256 `nix-prefetch-url "$url" --name "$name"`)
> +
> +  echo "    $key = {" >> $hashfile
> +  echo "      name = \"$name\";" >> $hashfile
> +  echo "      url = \"$url\";" >> $hashfile
> +  echo "      hash = \"$hash\";" >> $hashfile
> +  echo "    };" >> $hashfile

Done
