From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimalIso: remove ruby2.7
Date: Tue, 18 May 2021 13:49:26 +0000
Message-ID: <123502.c843188841@nixpkgs.nixlore.dev>
In-Reply-To: <123502@nixpkgs.nixlore.dev>
References: <123502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123502#issuecomment-843188841
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding Git: We did use `asciidoc` in the past but switched to `asciidoctor` in bbf96d898b96ea2d1ff19a09e545499e4f32d8d0 (#102020). It looks like this was mainly done to avoid a Python 2 dependency but "Asciidoc is severely outdated and is replaced by asciidoctor, according to https://github.com/asciidoc/asciidoc" might still be relevant (but I don't see that statement on the linked page anymore).

Git only seems to state the following:
https://github.com/git/git/blob/a65ce7f831aa5fcc596c6d23fcde543d98b39bd7/INSTALL#L200-L202
> All formats require at least asciidoc 8.4.1. Alternatively, you can   use Asciidoctor (requires Ruby) by passing USE_ASCIIDOCTOR=YesPlease   to make. You need at least Asciidoctor version 1.5.<br class="Apple-interchange-newline">

---

cc @braunse (bbf96d898b96ea2d1ff19a09e545499e4f32d8d0) and @raboof (91099b08aebb1aa5c98fe2b5b33f37d6f927d194)
