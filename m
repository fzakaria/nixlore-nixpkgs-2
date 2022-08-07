From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Sun, 07 Aug 2022 13:42:13 +0000
Message-ID: <182360.rc939670195@nixpkgs.nixlore.dev>
In-Reply-To: <182360.patch.85aeeac28dea@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.patch.85aeeac28dea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r939670195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cups-pdf-to-pdf/default.nix b/pkgs/misc/cups/drivers/cups-pdf-to-pdf/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    longDescription = ''
> +      cups-pdf is a CUPS backend that generates a PDF file for
> +      each print job and puts this file into a folder on the local
> +      machine such that the print job's owner can access the file.
> +
> +      https://www.cups-pdf.de/
> +
> +      ${pname} is a fork of cups-pdf which tries hard to preserve

```suggestion
      cups-pdf-to-pdf is a fork of cups-pdf which tries hard to preserve
```
substitutung pname wherever possible is not improving code quality
