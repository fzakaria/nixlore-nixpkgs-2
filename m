From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tastytrade: init at 2.5.4
Date: Wed, 15 Jan 2025 17:51:44 +0000
Message-ID: <260108.rc1917105877@nixpkgs.nixlore.dev>
In-Reply-To: <260108.patch.3565cbab563f@nixpkgs.nixlore.dev>
References: <260108@nixpkgs.nixlore.dev> <260108.patch.3565cbab563f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260108#discussion_r1917105877
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tastytrade/package.nix b/pkgs/by-name/ta/tastytrade/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    dpkg
> +    makeBinaryWrapper
> +  ];
> +
> +  buildInputs = [
> +    stdenv.cc.cc.lib

```suggestion
    (lib.getLib stdenv.cc.cc)
```
#354197
