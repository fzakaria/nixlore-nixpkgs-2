From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate-libcds: init at 1.0.0
Date: Tue, 09 Nov 2021 04:17:01 +0000
Message-ID: <145157.rc745276547@nixpkgs.nixlore.dev>
In-Reply-To: <145157@nixpkgs.nixlore.dev>
References: <145157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145157#discussion_r745276547
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcds/default.nix b/pkgs/development/libraries/libcds/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  checkInputs = [
> +    valgrind
> +    gcovr
> +  ];
> +
> +  patches = [ ./Makefile.patch ];
> +
> +  makefile = "Makefile";

shoudl be the default
```suggestion
```
