From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: 6.17.0 -> 6.19.1
Date: Tue, 30 May 2023 15:00:02 +0000
Message-ID: <235002.rc1210418093@nixpkgs.nixlore.dev>
In-Reply-To: <235002.patch.bc7c676b07c2@nixpkgs.nixlore.dev>
References: <235002@nixpkgs.nixlore.dev> <235002.patch.bc7c676b07c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235002#discussion_r1210418093
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/podofo/0.10.x.nix b/pkgs/development/libraries/podofo/0.10.x.nix
> @@ -0,0 +1,66 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/podofo/podofo";
> +    description = "A library to work with the PDF file format";
> +    platforms = platforms.all;
> +    license = with licenses; [ gpl2Plus lgpl2Plus ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/podofo/podofo";
    description = "A library to work with the PDF file format";
    platforms = lib.platforms.all;
    license = with lib.licenses; [ gpl2Plus lgpl2Plus ];
    maintainers = [];
  };
```
