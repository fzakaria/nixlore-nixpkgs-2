From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meme-bingo-web: init at 0.2.0
Date: Thu, 31 Aug 2023 18:13:58 +0000
Message-ID: <252600.rc1312027640@nixpkgs.nixlore.dev>
In-Reply-To: <252600.patch.b4e151b9bcc5@nixpkgs.nixlore.dev>
References: <252600@nixpkgs.nixlore.dev> <252600.patch.b4e151b9bcc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252600#discussion_r1312027640
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/meme-bingo-web/default.nix b/pkgs/servers/web-apps/meme-bingo-web/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "meme-bingo-web";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "annaaurora";
> +    repo = pname;

```suggestion
    repo = "meme-bingo-web";
```
