From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] add srapenne as maintainer
Date: Wed, 05 Oct 2022 13:35:29 +0000
Message-ID: <194484.rc987931543@nixpkgs.nixlore.dev>
In-Reply-To: <194484.patch.a7aa87ae68c4@nixpkgs.nixlore.dev>
References: <194484@nixpkgs.nixlore.dev> <194484.patch.a7aa87ae68c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194484#discussion_r987931543
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/yacreader/default.nix b/pkgs/applications/graphics/yacreader/default.nix
> @@ -22,5 +22,6 @@ mkDerivation rec {
>      description = "A comic reader for cross-platform reading and managing your digital comic collection";
>      homepage = "http://www.yacreader.com";
>      license = lib.licenses.gpl3;
> +    maintainers = with maintainers; [ srapenne ];

```suggestion
    maintainers = with lib.maintainers; [ srapenne ];
```
