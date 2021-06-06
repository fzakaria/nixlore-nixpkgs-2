From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Sun, 06 Jun 2021 08:43:31 +0000
Message-ID: <125404.rc646098394@nixpkgs.nixlore.dev>
In-Reply-To: <125404.rc646027974@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev> <125404.rc646027974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#discussion_r646098394
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailsuite/default.nix b/pkgs/development/python-modules/mailsuite/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  propagatedBuildInputs = with pythonPackages; [
> +    dnspython
> +    html2text
> +    mail-parser
> +    IMAPClient
> +  ];
> +

Yeah, the tests are excluded from the PyPi package. The NixOS test should be more comprehensive anyway and if we want, we can add more test reports to it.
