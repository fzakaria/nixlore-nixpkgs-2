From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustls-ffi: init at 0.9.2 and make possible to build Apache mod_tls with it
Date: Sun, 26 Mar 2023 21:41:23 +0000
Message-ID: <213168.rc1148652418@nixpkgs.nixlore.dev>
In-Reply-To: <213168.patch.ce5b2e3773cc@nixpkgs.nixlore.dev>
References: <213168@nixpkgs.nixlore.dev> <213168.patch.ce5b2e3773cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213168#discussion_r1148652418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
> @@ -2,6 +2,7 @@
>  , nixosTests
>  , proxySupport ? true
>  , sslSupport ? true, openssl
> +, tlsSupport ? false, rustls-ffi, Foundation

I am not super happy with those two option names since ssl and tls are often used interchangeably and openssl so far also had tls support.
