From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evelens: init at 1.5.5
Date: Sun, 13 Dec 2026 17:41:59 +0000
Message-ID: <601820.rc4905332403@nixpkgs.nixlore.dev>
In-Reply-To: <601820.patch.de7fd1f9970a@nixpkgs.nixlore.dev>
References: <601820@nixpkgs.nixlore.dev> <601820.patch.de7fd1f9970a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601820#discussion_r4905332403
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213174159.fW4ivJSkInpvZwW9ZT9Nt5R2Dp66ERaRFUXXneY3sWE@z>

> diff --git a/pkgs/by-name/ev/evelens/package.nix b/pkgs/by-name/ev/evelens/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    makeWrapper
> +    copyDesktopItems
> +  ];
> +
> +  buildInputs = [
> +    (lib.getLib stdenv.cc.cc)
> +    fontconfig
> +  ];

```suggestion

```
Probably not needed
