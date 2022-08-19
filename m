From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zonemaster-cli: init at 4.0.1
Date: Fri, 19 Aug 2022 09:41:47 +0000
Message-ID: <187052.rc950011367@nixpkgs.nixlore.dev>
In-Reply-To: <187052.patch.213d35b0dd18@nixpkgs.nixlore.dev>
References: <187052@nixpkgs.nixlore.dev> <187052.patch.213d35b0dd18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187052#discussion_r950011367
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -26049,6 +26091,90 @@ let
> [...]
> +      #   Failed test 'make distcheck gives empty output'
> +      #   at t/manifest.t line 36.
> +      #          got: 'No such file: t/Test-dnssec.t
> +      # '
> +      #     expected: ""
> +      # Looks like you failed 1 test of 2.
> +      rm -f t/manifest.t
> +    '';

The large comment blocks with TAP failures are a bit too noisy imho, it's usually good enough to say that you're disabling network tests or something like that :-)
