From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: 4.1.1 -> 4.1.2
Date: Mon, 26 Apr 2021 17:52:03 +0000
Message-ID: <120751.rc620520254@nixpkgs.nixlore.dev>
In-Reply-To: <120751.rc620510888@nixpkgs.nixlore.dev>
References: <120751@nixpkgs.nixlore.dev> <120751.rc620510888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120751#discussion_r620520254
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -51,9 +51,14 @@ python3.pkgs.buildPythonApplication {
> [...]
> +    sha256 = "05m6vbd4sfjk536kwa5wa3kv21jxxqnglx0ddvnmxfhf98371bhk";
>    };
>  
> +  patches = [
> +    # Needed to use dnspython 2.1
> +    ./relax-dnspython-version.patch
> +  ];
> +

Done
