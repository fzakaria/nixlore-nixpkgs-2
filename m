From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Wed, 29 Sep 2021 02:13:20 +0000
Message-ID: <137939.rc718095652@nixpkgs.nixlore.dev>
In-Reply-To: <137939.rc712001658@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.rc712001658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r718095652
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -1,27 +1,50 @@
> [...]
> +, openssl
> +, libpcap
> +, python3
> +, curl
> +, Security
> +, CoreFoundation
> +, cctools
> +, lzma ? null

I believe you can bring it to scope but add it as input of the versions that is newer than 4.4.
