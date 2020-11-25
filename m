From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-boxes: 3.38.1 -> 3.38.2
Date: Wed, 25 Nov 2020 09:21:35 +0000
Message-ID: <104854.c733578294@nixpkgs.nixlore.dev>
In-Reply-To: <104854@nixpkgs.nixlore.dev>
References: <104854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104854#issuecomment-733578294
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changes](https://ftp.gnome.org/pub/GNOME/sources/gnome-boxes/3.38/gnome-boxes-3.38.2.news) look okay:

> 3.38.2 - Nov 20, 2020
> =====================
>
> Changes since 3.38.2
>
>   - Improve handling of file extensions
>   - Update recommended downloads to latest distro releases
>   - Update download URLs for GNOME OS
>   - Install GNOME OS under the Boxes osinfo custom database
>   - Added/updated/fixed translations:
>     - Catalan
>     - British English
>     - Danish
>     - Turkish
>
> All contributors to this release:
>
> Ask Hjorth Larsen <asklarsen@gmail.com>
> Bruce Cowan <bruce@bcowan.me.uk>
> Emin Tufan Çetin <etcetin@gmail.com>
> Felipe Borges <felipeborges@gnome.org>
> Jordi Mas <jmas@softcatala.org>

Need to check if the custom osinfo database gets added to `XDG_DATA_DIRS`. Also was NixOS 20.09 added to osinfo yet?
