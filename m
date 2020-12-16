From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g810-led: init at 0.4.2
Date: Wed, 16 Dec 2020 20:00:31 +0000
Message-ID: <92119.rc544584655@nixpkgs.nixlore.dev>
In-Reply-To: <92119.patch.5be3578ed222@nixpkgs.nixlore.dev>
References: <92119@nixpkgs.nixlore.dev> <92119.patch.5be3578ed222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92119#discussion_r544584655
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/g810-led/default.nix b/pkgs/misc/g810-led/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ln -s \./g810-led $out/bin/g213-led
> +    ln -s \./g810-led $out/bin/g410-led
> +    ln -s \./g810-led $out/bin/g413-led
> +    ln -s \./g810-led $out/bin/g512-led
> +    ln -s \./g810-led $out/bin/g513-led
> +    ln -s \./g810-led $out/bin/g610-led
> +    ln -s \./g810-led $out/bin/g815-led
> +    ln -s \./g810-led $out/bin/g910-led

Why `ln -s` and not `cp`? Or `install`?
