From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Integration Test Driver: Improve documentation, Sync Docs with Code docstrings
Date: Sun, 09 Jul 2023 12:24:15 +0000
Message-ID: <242135.rc1257473737@nixpkgs.nixlore.dev>
In-Reply-To: <242135.r1520892895@nixpkgs.nixlore.dev>
References: <242135@nixpkgs.nixlore.dev> <242135.r1520892895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242135#discussion_r1257473737
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/doc.py b/nixos/lib/test-driver/doc.py
> @@ -0,0 +1,63 @@
> +import ast
> +import sys
> +
> +"""
> +This program takes all the Machine class methods and prints its methods in
> +markdown-style. These can then be included in the NixOS test driver
> +documentation, which is then always in sync with the code.

```suggestion
markdown style, assuming the docstrings themselves are also in markdown.

These are included in the test driver documentation in the NixOS manual.
See https://nixos.org/manual/nixos/stable/#ssec-machine-objects
```

I think synchronicity is implied.
