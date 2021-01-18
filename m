From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pkgs/tools/compression: cleanup of various packages
Date: Mon, 18 Jan 2021 18:53:21 +0000
Message-ID: <104849.rc559749153@nixpkgs.nixlore.dev>
In-Reply-To: <104849.patch.cd3aa72427c3@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev> <104849.patch.cd3aa72427c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849#discussion_r559749153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/dejsonlz4/default.nix b/pkgs/tools/compression/dejsonlz4/default.nix
> @@ -1,28 +1,30 @@
> [...]
> -      description = "Decompress Mozilla Firefox bookmarks backup files";
> -      homepage = "https://github.com/avih/dejsonlz4";
> -      license = licenses.bsd2;
> -      maintainers = with maintainers; [ mt-caret ];
> -      platforms = platforms.linux;
> -    };
> -  }
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
