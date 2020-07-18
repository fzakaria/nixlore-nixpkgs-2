From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snap7: init at 1.4.2
Date: Sat, 18 Jul 2020 09:18:06 +0000
Message-ID: <92880.rc456770043@nixpkgs.nixlore.dev>
In-Reply-To: <92880.patch.0e0ad1a7a223@nixpkgs.nixlore.dev>
References: <92880@nixpkgs.nixlore.dev> <92880.patch.0e0ad1a7a223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92880#discussion_r456770043
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/snap7/default.nix b/pkgs/development/libraries/snap7/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    postFetch = ''
> +      ${p7zip}/bin/7z x $downloadedFile
> +      mkdir $out
> +      cp -r snap7-full-${version}/* $out/
> +    '';
> +  };
> +
> +  outputs = [ "out" "doc" ];

```suggestion
  outputs = [ "out" "dev" "doc" ];
```
