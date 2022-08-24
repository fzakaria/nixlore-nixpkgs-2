From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.sphinxHook: Add support for multiple builders
Date: Wed, 24 Aug 2022 21:33:18 +0000
Message-ID: <188032.rc954319027@nixpkgs.nixlore.dev>
In-Reply-To: <188032.rc954315480@nixpkgs.nixlore.dev>
References: <188032@nixpkgs.nixlore.dev> <188032.rc954315480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188032#discussion_r954319027
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -744,6 +744,53 @@ with the exception of `other` (see `format` in
> [...]
> +  # Use multiple builders
> +  sphinxBuilders = [
> +    "singlehtml"
> +    "man"
> +  ];
> +```
> +
> +Overwrite `sphinxRoot` when the hook is unable to find your

IMO a detail that when documented will likely drift from the actual implemenation. My recommendation is to just set the `sphinxRoot`, when it isn't found.
