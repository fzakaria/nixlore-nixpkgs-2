From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_17: init at 1.17.1
Date: Thu, 05 Aug 2021 12:18:45 +0000
Message-ID: <127519.rc683398983@nixpkgs.nixlore.dev>
In-Reply-To: <127519.patch.28bc3d396f5f@nixpkgs.nixlore.dev>
References: <127519@nixpkgs.nixlore.dev> <127519.patch.28bc3d396f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127519#discussion_r683398983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
> @@ -0,0 +1,280 @@
> [...]
> +    ln -s $GOROOT_FINAL/bin $out/bin
> +    runHook postInstall
> +  '';
> +
> +  disallowedReferences = [ goBootstrap ];
> +
> +  meta = with lib; {
> +    homepage = "http://golang.org/";

```suggestion
    homepage = "https://golang.org/";
```
