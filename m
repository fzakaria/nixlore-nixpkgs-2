From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Sun, 07 Aug 2022 13:41:40 +0000
Message-ID: <182360.rc939670137@nixpkgs.nixlore.dev>
In-Reply-To: <182360.patch.85aeeac28dea@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.patch.85aeeac28dea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r939670137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cups-pdf-to-pdf/default.nix b/pkgs/misc/cups/drivers/cups-pdf-to-pdf/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  '';
> +  passthru.tests.vmtest = nixosTests.cups-pdf;
> +  meta = rec {
> +    description = "A CUPS backend that turns print jobs into searchable PDF files";
> +    downloadPage = homepage;
> +    homepage = "https://github.com/alexivkin/CUPS-PDF-to-PDF";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = [ lib.maintainers.yarny ];

```suggestion
    license = licenses.gpl2Only;
    maintainers = [ maintainers.yarny ];
```
