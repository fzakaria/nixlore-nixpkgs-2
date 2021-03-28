From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whatsapp-for-linux: init-at 1.1.5
Date: Sun, 28 Mar 2021 20:54:08 +0000
Message-ID: <117908.rc602931106@nixpkgs.nixlore.dev>
In-Reply-To: <117908.patch.084c3e784431@nixpkgs.nixlore.dev>
References: <117908@nixpkgs.nixlore.dev> <117908.patch.084c3e784431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117908#discussion_r602931106
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/whatsapp-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/whatsapp-for-linux/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  cmake -DCMAKE_BUILD_TYPE=Release .
> +  make
> +  make install
> +  runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.whatsapp.com/";

```suggestion
    homepage = "https://github.com/eneshecan/whatsapp-for-linux";
```
