From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gog-downloader: init at 1.2.3
Date: Sun, 30 Jul 2023 21:09:20 +0000
Message-ID: <245971.rc1278619046@nixpkgs.nixlore.dev>
In-Reply-To: <245971.patch.c4f2ed207d8e@nixpkgs.nixlore.dev>
References: <245971@nixpkgs.nixlore.dev> <245971.patch.c4f2ed207d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245971#discussion_r1278619046
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/gog-downloader/default.nix b/pkgs/tools/games/gog-downloader/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +let
> +  pname = "gog-downloader";
> +  version = "1.2.3";
> +  hash = "0kv09vmrz6dcjvaf2sw89cpb14wdr01r1kkzg84szfxwzr5bcc9p";
> +in
> +stdenv.mkDerivation {
> +  inherit pname version hash;

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "gog-downloader";
  version = "1.2.3";
```
