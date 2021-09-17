From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Fri, 17 Sep 2021 09:13:43 +0000
Message-ID: <137939.rc710891595@nixpkgs.nixlore.dev>
In-Reply-To: <137939.rc710390897@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.rc710390897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r710891595
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -1,27 +1,50 @@
> [...]
> +, pcre-cpp
> +, snappy
> +, zlib
> +, libyamlcpp
> +, sasl
> +, openssl
> +, libpcap
> +, python27

Haven't touched that part, but it does seem that it is redundant as it is not used anywhere in the rest of the code. I'll remove it.
