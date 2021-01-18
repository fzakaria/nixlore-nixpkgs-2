From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unciv: init at 3.12.8
Date: Mon, 18 Jan 2021 21:31:03 +0000
Message-ID: <91123.rc559802489@nixpkgs.nixlore.dev>
In-Reply-To: <91123.rc559752953@nixpkgs.nixlore.dev>
References: <91123@nixpkgs.nixlore.dev> <91123.rc559752953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91123#discussion_r559802489
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unciv/default.nix b/pkgs/games/unciv/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
> +    sha256 = "14l54nj075rmy34li7gfr7b5v6wpvb81i4h2xlv9jj2ps38rk4yy";
> +  };
> +
> +  phases = "installPhase";
> +

Removed it according to your suggestion and got this:
```
building '/nix/store/rynrlpyag3zj0gqpnbsr8gvlky3s5887-unciv-3.12.8.drv'...
unpacking sources
unpacking source archive /nix/store/xkimqn9978bpfy9bf0cnx0bk7blcygk1-Unciv.jar
do not know how to unpack source archive /nix/store/xkimqn9978bpfy9bf0cnx0bk7blcygk1-Unciv.jar
builder for '/nix/store/rynrlpyag3zj0gqpnbsr8gvlky3s5887-unciv-3.12.8.drv' failed with exit code 1
```
