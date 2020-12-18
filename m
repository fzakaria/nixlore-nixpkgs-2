From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylode: init at 2.8.6
Date: Fri, 18 Dec 2020 08:52:15 +0000
Message-ID: <95863.rc545671860@nixpkgs.nixlore.dev>
In-Reply-To: <95863.rc475546752@nixpkgs.nixlore.dev>
References: <95863@nixpkgs.nixlore.dev> <95863.rc475546752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95863#discussion_r545671860
X-GitHub-Login: doronbehar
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

@koslambrou would you like to update this PR with tests enabled and version 2.8.4?
