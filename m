From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add virtualxt package at version 0.9
Date: Mon, 04 Sep 2023 07:27:30 +0000
Message-ID: <253167.rc1314539491@nixpkgs.nixlore.dev>
In-Reply-To: <253167.patch.e83346336570@nixpkgs.nixlore.dev>
References: <253167@nixpkgs.nixlore.dev> <253167.patch.e83346336570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253167#discussion_r1314539491
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/virtualxt/default.nix b/pkgs/applications/emulators/virtualxt/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +      homepage = "https://virtualxt.org";
> +      description = "A portable, lightweight IBM PC/XT emulator written in C.";
> +      licenses = lib.licenses.free;

```suggestion
      license = lib.licenses.zlib;
```

The license appears to be the [zlib license](https://en.wikipedia.org/wiki/Zlib_License). You can find it [here](https://github.com/andreas-jonsson/virtualxt/blob/develop/LICENSE).
