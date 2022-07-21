From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Thu, 21 Jul 2022 10:18:19 +0000
Message-ID: <181821.rc926507535@nixpkgs.nixlore.dev>
In-Reply-To: <181821.rc922875300@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.rc922875300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r926507535
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -1,26 +1,31 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "0y1ay8is54k3y82vagdy0jsa3nfkczpvnqfcjm5n9iarayaxaq8p";
> +    sha256 = "KT1XvhT9t07/ubsqzrVUp4iKcpVc1Z+saGF4pm2RsgQ=";
>      fetchSubmodules = true;
>    };
>  
> -  nativeBuildInputs = [ cmake pkg-config ];
> +  nativeBuildInputs = [ meson ninja cmake pkg-config protobuf git ];

well I safely dropped Git after testing. No idea why Meson was complaining before
