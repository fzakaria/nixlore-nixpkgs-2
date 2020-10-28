From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_3_2: init at 3.2.5, libressl_3_1: 3.1.4 -> 3.1.5
Date: Wed, 28 Oct 2020 20:35:03 +0000
Message-ID: <101510.rc513743172@nixpkgs.nixlore.dev>
In-Reply-To: <101510.rc513734827@nixpkgs.nixlore.dev>
References: <101510@nixpkgs.nixlore.dev> <101510.rc513734827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101510#discussion_r513743172
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14793,11 +14793,11 @@ in
>  
>    inherit (callPackages ../development/libraries/libressl { })
>      libressl_3_0
> -    libressl_3_1;

Regarding 3.1, LibreSSL 3.2 may or may not introduce incompatibilities with its consumers, so I think it is convenient to keep it until at least EOL to address such issues.
