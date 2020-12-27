From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylode: init at 2.8.6
Date: Sun, 27 Dec 2020 18:33:11 +0000
Message-ID: <95863.rc549149684@nixpkgs.nixlore.dev>
In-Reply-To: <95863.rc475546752@nixpkgs.nixlore.dev>
References: <95863@nixpkgs.nixlore.dev> <95863.rc475546752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95863#discussion_r549149684
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/pylode/default.nix b/pkgs/misc/pylode/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pytest
> +    falcon
> +    isodate
> +    six
> +  ];
> +
> +  # Import errors in pylode tests
> +  doCheck = false;

@doronbehar  Still have to wait for 2.8.5. The tests are failing in 2.8.4 and the commit that solves this was added the day after the 2.8.4 release.
