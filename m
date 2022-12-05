From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dm-sans: init at 1.002
Date: Mon, 05 Dec 2022 21:25:19 +0000
Message-ID: <194771.rc1040111670@nixpkgs.nixlore.dev>
In-Reply-To: <194771.patch.6054e49c0228@nixpkgs.nixlore.dev>
References: <194771@nixpkgs.nixlore.dev> <194771.patch.6054e49c0228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194771#discussion_r1040111670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/dm-sans/default.nix b/pkgs/data/fonts/dm-sans/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  url = "https://github.com/googlefonts/dm-fonts/releases/download/v${version}/DeepMindSans_v${version}.zip";
> +  stripRoot = false;
> +
> +  sha256 = "sha256-RSHHxiCac18qqF+hW5M3BbBcra4AQpNLLlUmhiWj9f8=";
> +
> +  postFetch = ''
> +    mkdir -p $out/share/fonts/truetype
> +    mv *.ttf $out/share/fonts/truetype

```
unpacking source archive /build/DeepMindSans_v1.002.zip
mv: missing destination file operand after '/nix/store/6qj7qpjs6nrs5myb7v1bc6gr78adc52v-dm-sans-1.002/share/fonts/truetype'
Try 'mv --help' for more information.
```
