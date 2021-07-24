From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: init at 2020-09-21
Date: Sat, 24 Jul 2021 23:27:49 +0000
Message-ID: <99016.rc676056877@nixpkgs.nixlore.dev>
In-Reply-To: <99016.patch.72a1547b4a91@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev> <99016.patch.72a1547b4a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016#discussion_r676056877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/photoprism/default.nix b/pkgs/servers/web-apps/photoprism/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    # install tensorflow models
> +    cp -r ${nasnet}/nasnet $out/assets
> +    cp -r ${nsfw}/nsfw $out/assets
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
