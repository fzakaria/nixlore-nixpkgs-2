From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-secrets: 0.12.4 -> 0.14.3
Date: Sat, 23 Jan 2021 22:01:04 +0000
Message-ID: <107820.rc563204751@nixpkgs.nixlore.dev>
In-Reply-To: <107820.rc563202783@nixpkgs.nixlore.dev>
References: <107820@nixpkgs.nixlore.dev> <107820.rc563202783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107820#discussion_r563204751
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/detect-secrets/default.nix b/pkgs/development/tools/detect-secrets/default.nix
> @@ -1,29 +1,58 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "01y5xd0irxxib4wnf5834gwa7ibb81h5y4dl8b26gyzgvm5zfpk1";
> +    sha256 = "0c4hxih9ljmv0d3izq5idyspk5zci26gdb6lv9klwcshwrfkvxj0";
>    };
>  
> -  propagatedBuildInputs = [ pyyaml ]
> +  propagatedBuildInputs = [ pyyaml requests ]
>      ++ lib.optionals isPy27 [ configparser enum34 future functools32 ];

Disabled for Python 2.7.
