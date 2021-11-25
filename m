From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init http3 libraries
Date: Thu, 25 Nov 2021 13:33:38 +0000
Message-ID: <147359.rc756894283@nixpkgs.nixlore.dev>
In-Reply-To: <147359.patch.89dd3384d1e0@nixpkgs.nixlore.dev>
References: <147359@nixpkgs.nixlore.dev> <147359.patch.89dd3384d1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147359#discussion_r756894283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18806,6 +18808,9 @@ with pkgs;
>    nghttp2 = callPackage ../development/libraries/nghttp2 { };
>    libnghttp2 = nghttp2.lib;
>  
> +  nghttp3 = callPackage ../development/libraries/nghttp3 { };
> +  ngtcp2 = callPackage ../development/libraries/ngtcp2 { };

```suggestion
  nghttp3 = callPackage ../development/libraries/nghttp3 { };

  ngtcp2 = callPackage ../development/libraries/ngtcp2 { };
```
