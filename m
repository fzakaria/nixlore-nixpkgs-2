From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] concord: init at 2.2.0
Date: Mon, 30 Jan 2023 16:26:06 +0000
Message-ID: <213598.rc1090857530@nixpkgs.nixlore.dev>
In-Reply-To: <213598.rc1090823020@nixpkgs.nixlore.dev>
References: <213598@nixpkgs.nixlore.dev> <213598.rc1090823020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213598#discussion_r1090857530
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    curl
> +  ];
> +
> +  installFlags = [
> +  	"PREFIX=${"out"}"

It's not a default, with `installFlags` commented out:
```
installing
install flags: SHELL=/nix/store/wim4mqpn8lxhhr10p2kd070hyj152lil-bash-5.1-p16/bin/bash install
mkdir: cannot create directory '/usr': Permission denied
make: *** [Makefile:39: install] Error 1
```
