From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sfeed: init at 0.9.20
Date: Mon, 18 Jan 2021 19:44:24 +0000
Message-ID: <107173.rc559767560@nixpkgs.nixlore.dev>
In-Reply-To: <107173.patch.7a8f5d059b5f@nixpkgs.nixlore.dev>
References: <107173@nixpkgs.nixlore.dev> <107173.patch.7a8f5d059b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107173#discussion_r559767560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sfeed/default.nix b/pkgs/tools/misc/sfeed/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir $out
> +    make install PREFIX=$out
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
