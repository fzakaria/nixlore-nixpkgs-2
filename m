From: "guilhermehas" <guilhermehas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.cubical: 0.2 -> 0.3pred5030a9
Date: Fri, 23 Jul 2021 21:20:12 +0000
Message-ID: <131226.rc675871515@nixpkgs.nixlore.dev>
In-Reply-To: <131226.patch.36935f973699@nixpkgs.nixlore.dev>
References: <131226@nixpkgs.nixlore.dev> <131226.patch.36935f973699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131226#discussion_r675871515
X-GitHub-Login: guilhermehas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
> @@ -1,16 +1,14 @@
> [...]
>      owner = "agda";
> -    rev = "v${version}";
> -    sha256 = "07qlp2f189jvzbn3aqvpqk2zxpkmkxhhkjsn62iq436kxqj3z6c2";
> +    rev = "d5030a9c89070255fc575add4e9f37b97e6a0c0c";
> +    sha256 = "18achbxap4ikydigmz3m3xjfn3i9dw4rn8yih82vrlc01j02nqpi";
>    };
>  
>    LC_ALL = "en_US.UTF-8";

add this line:
```nix
   preConfigure = ''export AGDA_EXEC=agda'';
```
