From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparency: init at 1.5.1
Date: Tue, 15 Aug 2023 11:27:03 +0000
Message-ID: <249290.rc1294472711@nixpkgs.nixlore.dev>
In-Reply-To: <249290.patch.afd4607cf467@nixpkgs.nixlore.dev>
References: <249290@nixpkgs.nixlore.dev> <249290.patch.afd4607cf467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249290#discussion_r1294472711
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apparency/default.nix b/pkgs/os-specific/darwin/apparency/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  sourceRoot = "Apparency.app";
> +
> +  installPhase = ''
> +    mkdir -p "$out/Applications/Apparency.app"
> +    cp -R . "$out/Applications/Apparency.app"
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
