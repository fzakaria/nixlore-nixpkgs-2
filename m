From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Sun, 07 Aug 2022 13:35:58 +0000
Message-ID: <182360.rc939669317@nixpkgs.nixlore.dev>
In-Reply-To: <182360.patch.49a129ab4027@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.patch.49a129ab4027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r939669317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cups-pdf.nix b/nixos/modules/services/printing/cups-pdf.nix
> @@ -0,0 +1,205 @@
> [...]
> +      enable = (mkEnableOption "this cups-pdf instance")
> +               // { default = true; };
> +      installPrinter = (mkEnableOption ''
> +        a CUPS printer queue for this instance.
> +        The queue will be named after the instance and will use
> +        the <filename>CUPS-PDF_opt.ppd</filename> ppd file.
> +        If this is disabled, you need to add
> +        the queue yourself to use the instance

```suggestion
        The queue will be named after the instance and will use the <filename>CUPS-PDF_opt.ppd</filename> ppd file.
        If this is disabled, you need to add the queue yourself to use the instance
```
Such short lines are harder to read. We don't need to limit us to 60 characters. There is plenty of space left.
