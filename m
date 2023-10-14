From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Sat, 14 Oct 2023 15:29:55 +0000
Message-ID: <260902.rc1359438522@nixpkgs.nixlore.dev>
In-Reply-To: <260902@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1359438522
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [ bash glib ];
> +
> +  configureFlags = [
> +    "--localstatedir=/var"
> +  ];
> +
> +  postInstall = ''
> +    make sysconfigdir=/$out/etc/conf.d install

nitpicking
```suggestion
    make sysconfigdir=$out/etc/conf.d install
```
