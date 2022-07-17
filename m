From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Sun, 17 Jul 2022 19:02:57 +0000
Message-ID: <181821.rc922882884@nixpkgs.nixlore.dev>
In-Reply-To: <181821.rc922875300@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.rc922875300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r922882884
X-GitHub-Login: SuperSandro2000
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

Then we can remove pkg-config?

Where is git used? Isn't it optional https://github.com/Snaipe/Criterion/blob/354341759c48a15d6396579b99f4a01b7c3ae081/meson.build#L18 ? Can you post a error log?
