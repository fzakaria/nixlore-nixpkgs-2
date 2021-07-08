From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxen: init at 9.1.3
Date: Thu, 08 Jul 2021 00:19:21 +0000
Message-ID: <129573.rc665785454@nixpkgs.nixlore.dev>
In-Reply-To: <129573@nixpkgs.nixlore.dev>
References: <129573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129573#discussion_r665785454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -37,7 +37,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> -  buildInputs = [ openssl nettle expat libevent ]
> +  propagatedBuildInputs = [ libevent ];

You are sure about this change?
