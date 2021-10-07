From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i-dot-ming: init 7.01
Date: Thu, 07 Oct 2021 20:00:39 +0000
Message-ID: <140830.rc724491646@nixpkgs.nixlore.dev>
In-Reply-To: <140830.patch.813fb1e6ac21@nixpkgs.nixlore.dev>
References: <140830@nixpkgs.nixlore.dev> <140830.patch.813fb1e6ac21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140830#discussion_r724491646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/i-dot-ming/default.nix b/pkgs/data/fonts/i-dot-ming/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  postFetch = ''
> +    install -DT -m444 $downloadedFile $out/share/fonts/truetype/I.Ming/I.Ming.ttf
> +  '';
> +
> +  meta = {
> +    description = "An open source Pan-CJK serif typeface";
> +    homepage = "https://github.com/ichitenfont/I.Ming";
> +    license = lib.licenses.ipa;

Missing maintainer.
