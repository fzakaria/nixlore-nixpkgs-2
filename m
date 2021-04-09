From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yapesdl: init at 0.70.2
Date: Fri, 09 Apr 2021 19:39:54 +0000
Message-ID: <118922.rc610865793@nixpkgs.nixlore.dev>
In-Reply-To: <118922.patch.cc3060f5e86a@nixpkgs.nixlore.dev>
References: <118922@nixpkgs.nixlore.dev> <118922.patch.cc3060f5e86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118922#discussion_r610865793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yapesdl/default.nix b/pkgs/misc/emulators/yapesdl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    install --directory $out/bin $out/share/doc/$pname
> +    install yapesdl $out/bin/
> +    install README.SDL $out/share/doc/$pname/
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "http://yape.plus4.net/";

```suggestion
    homepage = "https://yape.plus4.net/";
```
