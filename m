From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Tue, 13 Sep 2022 00:34:48 +0000
Message-ID: <190682.rc969038513@nixpkgs.nixlore.dev>
In-Reply-To: <190682.rc967748794@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.rc967748794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r969038513
X-GitHub-Login: cpu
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

Using `unfreeRedistributable` seems reasonable to me as well. :+1: 

I've switched to that license in 65f142b. Separately I also made sure the COPYRIGHT file makes it into the output in 4aad58f.
