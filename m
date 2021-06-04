From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torus-trooper: init at 0.22
Date: Fri, 04 Jun 2021 15:03:08 +0000
Message-ID: <125651.rc645643639@nixpkgs.nixlore.dev>
In-Reply-To: <125651.patch.7c1a21412553@nixpkgs.nixlore.dev>
References: <125651@nixpkgs.nixlore.dev> <125651.patch.7c1a21412553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125651#discussion_r645643639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/torus-trooper/default.nix b/pkgs/games/torus-trooper/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  installPhase = ''
> +    install -Dm755 torus-trooper $out/bin/torus-trooper
> +    mkdir -p $out/share/games/torus-trooper
> +    cp -r barrage sounds images $out/share/games/torus-trooper/
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "http://www.asahi-net.or.jp/~cs8k-cyu/windows/tt_e.html";

```suggestion
    homepage = "https://www.asahi-net.or.jp/~cs8k-cyu/windows/tt_e.html";
```
