From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ng: 1.4.5 -> 1.5.0
Date: Mon, 23 Aug 2021 21:51:28 +0000
Message-ID: <135475.rc694333853@nixpkgs.nixlore.dev>
In-Reply-To: <135475.patch.ca8482a6a726@nixpkgs.nixlore.dev>
References: <135475@nixpkgs.nixlore.dev> <135475.patch.ca8482a6a726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135475#discussion_r694333853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ng/default.nix b/pkgs/applications/office/paperless-ng/default.nix
> @@ -40,20 +40,18 @@ let
> [...]
> +    sha256 = "oVSq0AWksuWC81MF5xiZ6ZbdKKtqqphmL+xIzJLaDMw=";
>    };
>  
>    format = "other";
>  
>    # Make bind address configurable
> -  # Fix tests with Pillow 8.3.1: https://github.com/jonaswinkler/paperless-ng/pull/1183
>    prePatch = ''

```suggestion
  postPatch = ''
```
