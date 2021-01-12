From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuse: init at 0.8
Date: Tue, 12 Jan 2021 12:39:42 +0000
Message-ID: <109064.rc555740535@nixpkgs.nixlore.dev>
In-Reply-To: <109064.patch.d33cb80508f6@nixpkgs.nixlore.dev>
References: <109064@nixpkgs.nixlore.dev> <109064.patch.d33cb80508f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109064#discussion_r555740535
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/abuse/default.nix b/pkgs/games/abuse/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +    install -Dm644 doc/abuse.png $out/share/pixmaps/abuse.png
> +  '';
> +
> +  nativeBuildInputs = [ copyDesktopItems ];
> +  buildInputs       = [ SDL SDL_mixer freepats ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
See #108938
