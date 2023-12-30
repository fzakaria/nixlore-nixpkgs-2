From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salmon: init at 1.10.2
Date: Sat, 30 Dec 2023 00:51:46 +0000
Message-ID: <253179.rc1438450573@nixpkgs.nixlore.dev>
In-Reply-To: <253179.patch.dcb93f2776c3@nixpkgs.nixlore.dev>
References: <253179@nixpkgs.nixlore.dev> <253179.patch.dcb93f2776c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253179#discussion_r1438450573
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libstaden-read/package.nix b/pkgs/by-name/li/libstaden-read/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  patches = [
> +    # Needed so that the lib can be detected
> +    ./libstaden-install-config-header.patch
> +  ];
> +
> +  buildInputs = [ gcc zlib xz bzip2 ];

```suggestion
  buildInputs = [ zlib xz bzip2 ];
```
