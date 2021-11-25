From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init http3 libraries
Date: Thu, 25 Nov 2021 19:48:35 +0000
Message-ID: <147359.rc757104941@nixpkgs.nixlore.dev>
In-Reply-To: <147359.patch.955e944d95cf@nixpkgs.nixlore.dev>
References: <147359@nixpkgs.nixlore.dev> <147359.patch.955e944d95cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147359#discussion_r757104941
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp3/default.nix b/pkgs/development/libraries/nghttp3/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ngtcp2/nghttp3";
> +    description = "nghttp3 is an implementation of HTTP/3 mapping over QUIC and QPACK in C.";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +     maintainers = with maintainers; [ izorkin ];

```suggestion
    maintainers = with maintainers; [ izorkin ];
```
