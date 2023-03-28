From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustls-ffi: init at 0.9.2 and make possible to build Apache mod_tls with it
Date: Tue, 28 Mar 2023 16:04:55 +0000
Message-ID: <213168.rc1150852712@nixpkgs.nixlore.dev>
In-Reply-To: <213168.rc1148652418@nixpkgs.nixlore.dev>
References: <213168@nixpkgs.nixlore.dev> <213168.rc1148652418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213168#discussion_r1150852712
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
> @@ -2,6 +2,7 @@
>  , nixosTests
>  , proxySupport ? true
>  , sslSupport ? true, openssl
> +, tlsSupport ? false, rustls-ffi, Foundation

Done, thanks for the feedback.
