From: "nrdsp" <nrdsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Sat, 23 Jul 2022 15:59:09 +0000
Message-ID: <182360.rc928138164@nixpkgs.nixlore.dev>
In-Reply-To: <182360.rc928051896@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.rc928051896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r928138164
X-GitHub-Login: nrdsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -54,6 +54,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [appvm](https://github.com/jollheef/appvm), Nix based app VMs. Available as [virtualisation.appvm](options.html#opt-virtualisation.appvm.enable).
>  
> +- [cups-pdf-to-pdf](https://github.com/alexivkin/CUPS-PDF-to-PDF), a pdf-generating cups backend based on [cups-pdf](https://www.cups-pdf.de/).  Available as [services.printing.cups-pdf](#opt-services.printing.cups-pdf.enable).

@Yarny0, thank you for the full explanation regarding the reasons why this package should be registred as `cups-pdf` rather than `cups-pdf-to-pdf`. I concur that this is the right decision. I understand that even if someone were to need the original package for some reason (needing rasterized pdfs?), which is a remote possibility, they could still do so through the package option. Otherwise, it can be implemented in the future if the need arises. Bottom line, `cups-pdf-to-pdf` is a superior solution that caters to most people.
