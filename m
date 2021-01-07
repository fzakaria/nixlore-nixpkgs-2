From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_3_2: init at 3.2.5, libressl_3_1: 3.1.4 -> 3.1.5
Date: Thu, 07 Jan 2021 19:58:05 +0000
Message-ID: <101510.rc553556203@nixpkgs.nixlore.dev>
In-Reply-To: <101510.rc513732612@nixpkgs.nixlore.dev>
References: <101510@nixpkgs.nixlore.dev> <101510.rc513732612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101510#discussion_r553556203
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14793,11 +14793,11 @@ in
>  
>    inherit (callPackages ../development/libraries/libressl { })
>      libressl_3_0

Now [rust-openssl supports LibreSSL up to 3.3.1](https://github.com/sfackler/rust-openssl/blob/openssl-v0.10.32/openssl-sys/build/main.rs#L224-L228). I will revisit again soon(-ish).
