From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add SIL Abyssinica font
Date: Fri, 06 May 2022 20:42:14 +0000
Message-ID: <170354.rc867204062@nixpkgs.nixlore.dev>
In-Reply-To: <170354.patch.d09ee716bfbf@nixpkgs.nixlore.dev>
References: <170354@nixpkgs.nixlore.dev> <170354.patch.d09ee716bfbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170354#discussion_r867204062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/sil-abyssinica/default.nix b/pkgs/data/fonts/sil-abyssinica/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  postFetch = ''
> +    mkdir -p $out/share/fonts
> +    tar xf $downloadedFile --strip-components=1 -C $out/share/fonts AbyssinicaSIL-${version}/AbyssinicaSIL-R.ttf
> +  '';
> +
> +  meta = with lib; {
> +    description = "Unicode font for Ethiopian and Erythrean scripts (Amharic et al.)";
> +    homepage = "http://scripts.sil.org/AbyssinicaSIL";

```suggestion
    homepage = "https://software.sil.org/abyssinica/";
```
