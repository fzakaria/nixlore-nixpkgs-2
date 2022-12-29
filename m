From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylish: init at unstable-2022-12-05
Date: Thu, 29 Dec 2022 12:46:31 +0000
Message-ID: <208224.rc1058933002@nixpkgs.nixlore.dev>
In-Reply-To: <208224.patch.e772351a7267@nixpkgs.nixlore.dev>
References: <208224@nixpkgs.nixlore.dev> <208224.patch.e772351a7267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208224#discussion_r1058933002
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stylish/default.nix b/pkgs/applications/misc/stylish/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "d595412a949c6cdc7e151ae0cf929aa1958aa7f1";
> +    hash = "sha256-lFnzrYnTFWe8bvK//aC1+TapWIFNsNP60Msn7D0tk/0=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp "${src}/styli.sh" $out/bin
> +    chmod +x $out/bin/styli.sh

```suggestion
    chmod +x $out/bin/styli.sh
    runHook postInstall
```
