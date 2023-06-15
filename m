From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 15 Jun 2023 02:37:10 +0000
Message-ID: <222981.rc1230352289@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.80e6630e56e3@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.80e6630e56e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1230352289
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,245 @@
> +# File sets {#sec-fileset}
> +
> +The [`lib.fileset`](#sec-functions-library-fileset) functions allow you to work with _file sets_.
> +File sets efficiently represent a set of local files.
> +They can easily be created and combined for complex behavior.
> +Their files can also be added to the Nix store and used as a derivation source.

```suggestion
The contained files can also be added to the Nix store and used as a derivation source.
```
