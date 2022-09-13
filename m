From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Tue, 13 Sep 2022 21:27:19 +0000
Message-ID: <190682.rc970096826@nixpkgs.nixlore.dev>
In-Reply-To: <190682.rc967748794@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.rc967748794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r970096826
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

Unfortunately the heredity of this software is quite old (the earliest form was circa ~89) and predates much of the consensus around free software licensing that has evolved since.

>  (For example what if someone earned money from running the cache it was served from? How direct does this have to be?) 

I think it will be hard to address these concerns concretely but my understanding of the context in which the non-commercial clause was added leads me to believe that it's principally concerned with games being run on LDMud with a for-profit model.

> but I'm personally always going to be uncomfortable with licenses which contradict themselves like this.

Judging by the metric of emoji reactions (the most scientific of all metrics) I think @viraptor, @abathur and myself believe we've met the bar for unfreeRedistributable. I'm going to resolve this comment but would be open to more discussion if others disagree strongly.
