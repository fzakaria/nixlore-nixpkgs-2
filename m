From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minetest-mapserver: init at 4.7.0
Date: Tue, 10 Oct 2023 08:59:53 +0000
Message-ID: <259915.rc1351950637@nixpkgs.nixlore.dev>
In-Reply-To: <259915.rc1351634326@nixpkgs.nixlore.dev>
References: <259915@nixpkgs.nixlore.dev> <259915.rc1351634326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259915#discussion_r1351950637
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6424,6 +6424,10 @@
>      githubId = 1447245;
>      name = "Robin Gloster";
>    };
> +  gm6k = {
> +    email = "nix@quidecco.pl";

I prefer not to, which should work since it's supposed to be optional: https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L7

Considering that I'm looking forward to minimize dependencies on github, possibly abandoning it completely at some point, I would consider it counterproductive to base automation on github. In my experience, given the willingness to use them, open services like e-mail or matrix are not worse for automation that proprietary services like github.
