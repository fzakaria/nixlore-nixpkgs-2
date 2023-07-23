From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Sun, 23 Jul 2023 16:05:45 +0000
Message-ID: <238392.rc1271474276@nixpkgs.nixlore.dev>
In-Reply-To: <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1271474276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/hlsdk.nix b/pkgs/games/xash3d/hlsdk.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  src = fetchFromGitHub {
> +    owner = "FWGS";
> +    repo = "hlsdk-portable";
> +    inherit rev sha256;
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "FWGS";
    repo = "hlsdk-portable";
    inherit rev hash;
  };

  nativeBuildInputs = [ cmake ];
```
