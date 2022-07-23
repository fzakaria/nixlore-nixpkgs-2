From: "nrdsp" <nrdsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Sat, 23 Jul 2022 00:16:29 +0000
Message-ID: <182360.rc928051896@nixpkgs.nixlore.dev>
In-Reply-To: <182360@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r928051896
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

Although `cups-pdf-to-pdf` can be seen as an improvement on the original `cups-pdf`, I wonder if it should rather be registered as `services.printing.cups-pdf-to-pdf` to allow for any future pagacking of `cups-pdf`. Would love your thoughts on this.
