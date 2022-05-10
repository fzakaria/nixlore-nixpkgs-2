From: "serge-belov" <serge-belov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add SIL Abyssinica font
Date: Tue, 10 May 2022 04:14:04 +0000
Message-ID: <170354.rc868795796@nixpkgs.nixlore.dev>
In-Reply-To: <170354.rc867204062@nixpkgs.nixlore.dev>
References: <170354@nixpkgs.nixlore.dev> <170354.rc867204062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170354#discussion_r868795796
X-GitHub-Login: serge-belov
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

Fixed, thanks heaps for the feedback and your help with my PRs, @SuperSandro2000, I really appreciate it
