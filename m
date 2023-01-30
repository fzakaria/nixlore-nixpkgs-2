From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Mon, 30 Jan 2023 14:23:54 +0000
Message-ID: <213510.rc1090691670@nixpkgs.nixlore.dev>
In-Reply-To: <213510.rc1090319452@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.rc1090319452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1090691670
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-proxyprotocol/_.test.nix.cert.pem b/nixos/tests/nginx-proxyprotocol/_.test.nix.cert.pem
> @@ -0,0 +1,20 @@
> +-----BEGIN CERTIFICATE-----

That has other issues. We already have designated snake-oil certs for the acme test which you can reuse though.
