From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Tue, 13 Sep 2022 03:12:35 +0000
Message-ID: <190682.rc969108207@nixpkgs.nixlore.dev>
In-Reply-To: <190682.rc967748794@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.rc967748794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r969108207
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      and out-of-the-box support for the major mudlibs, of which the commented
> +      source body has been pretty much completed. During the course of work
> +      a lot of bug fixes and improvements found their way into the driver - much
> +      more than originally expected, and definitely enough to make LDMud
> +      a driver in its own right.
> +    '';
> +    # See https://github.com/ldmud/ldmud/blob/master/COPYRIGHT
> +    license = licenses.free;

I'm personally not entirely convinced this is unfreeRedistributable.

It says:

```
Permission is granted to use, extend and modify
the source code and any executables created from the source code
provided subject to the restriction that the source code and any
executables created therefrom may not be used in any way whatsoever
for monetary gain.
```

It's not clear to me that this is compatible with the redistribution clause. (For example what if someone earned money from running the cache it was served from? How direct does this have to be?) I'm not a lawyer, so idk what exactly is going on here.

but I'm personally always going to be uncomfortable with licenses which contradict themselves like this.
