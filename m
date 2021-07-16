From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Fri, 16 Jul 2021 15:33:21 +0000
Message-ID: <125404.rc671346805@nixpkgs.nixlore.dev>
In-Reply-To: <125404.rc646027974@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev> <125404.rc646027974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#discussion_r671346805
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

Oh, you're talking about mailsuite. It doesn't have any unit tests at all, so an import check would be good. I won't be able to fix this for a few days.
