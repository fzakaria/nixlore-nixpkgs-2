From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] austin, austin-python, austin-tui: init
Date: Sat, 19 Nov 2022 07:41:36 +0000
Message-ID: <198825.rc1027050908@nixpkgs.nixlore.dev>
In-Reply-To: <198825.rc1027039154@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev> <198825.rc1027039154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825#discussion_r1027050908
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/austin/default.nix b/pkgs/development/tools/profiling/austin/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    libbfd
> +    libiberty
> +    libunwind
> +    zlib
> +  ];
> +
> +  checkInputs = with python3Packages; [
> +    (austin-python.override { austin = null; })

(Let's dedup with the thread about $PATH lookup since this only exists as a direct consequence to it.)
