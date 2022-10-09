From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.linien: init at 0.5.3
Date: Sun, 09 Oct 2022 09:15:37 +0000
Message-ID: <195144.rc990760755@nixpkgs.nixlore.dev>
In-Reply-To: <195144.rc990710240@nixpkgs.nixlore.dev>
References: <195144@nixpkgs.nixlore.dev> <195144.rc990710240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195144#discussion_r990760755
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/misoc/default.nix b/pkgs/development/python-modules/misoc/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    asyncserial
> +    jinja2
> +    migen
> +  ];
> +
> +  checkInputs = [
> +    numpy
> +    microscope

> The package doesn't appear to make any mention of the `microscope` package and the tests pass fine without this here.

Thanks!
