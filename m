From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 28.13.0 -> 28.14.2
Date: Thu, 08 Oct 2020 17:37:20 +0000
Message-ID: <99536.c705720553@nixpkgs.nixlore.dev>
In-Reply-To: <99536@nixpkgs.nixlore.dev>
References: <99536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99536#issuecomment-705720553
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the mainstream pointing to use GTK3 in the future?

There's a [tracking issue](https://github.com/MoonchildProductions/Pale-Moon/issues/1719) for an officially sanctioned GTK3 build for the 29.0.0 milestone, the current official build instructions already contain switches for enabling it. The (current) plan for the official releases are:

> **Linux 32bit** / EL 6 build env / GCC 4.9 / GTK 2.24 / Minimum glibc 2.12 / Ends November 30th, 2020
> **Current Linux 64bit (GTK2 Version)** / EL 7 build env / GCC 7 or 8 / GTK 2.24 / Minimum glibc 2.17 / Ends June 30th, 2024
> **Future Linux 64bit GTK3 Version** / EL 8 build env / GCC 8+ / GTK 3.22 / Minimum glibc 2.28 / Ends whenever EL 8 does

My plan was to switch our builds over to GCC8 and GTK3 once upstream ship an official GTK3 binary of their own, just to be safe. GTK2 is fine for me until then.
