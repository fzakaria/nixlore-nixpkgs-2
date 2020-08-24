From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylode: init at 2.8.6
Date: Mon, 24 Aug 2020 13:48:08 +0000
Message-ID: <95863.rc475618826@nixpkgs.nixlore.dev>
In-Reply-To: <95863.rc475546752@nixpkgs.nixlore.dev>
References: <95863@nixpkgs.nixlore.dev> <95863.rc475546752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95863#discussion_r475618826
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

I checked in the upstream pyLODE package and it seems that the tests are failing over there with an import error. Opened an issue over there.
