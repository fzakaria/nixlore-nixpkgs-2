From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dogecoin: 1.14.2 -> 1.14.3
Date: Thu, 06 May 2021 21:10:57 +0000
Message-ID: <121941.rc627767225@nixpkgs.nixlore.dev>
In-Reply-To: <121941.patch.6c4791142efd@nixpkgs.nixlore.dev>
References: <121941@nixpkgs.nixlore.dev> <121941.patch.6c4791142efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121941#discussion_r627767225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/dogecoin.nix b/pkgs/applications/blockchains/dogecoin.nix
> @@ -7,18 +7,17 @@
> [...]
> +    sha256 = "15yjzyvgic96pybadfk37zb032xvra0v37iphbnh15dci2fd934j";
>    };
>  
> -  nativeBuildInputs = [ pkg-config autoreconfHook ];
> -  buildInputs = [ openssl db5 openssl util-linux
> -                  protobuf boost zlib miniupnpc libevent ]
> +  nativeBuildInputs = [ pkg-config autoreconfHook util-linux ];
> +  buildInputs = [ openssl db5 openssl protobuf boost zlib miniupnpc libevent ]

```suggestion
  buildInputs = [ openssl db5 protobuf boost zlib miniupnpc libevent ]
```
