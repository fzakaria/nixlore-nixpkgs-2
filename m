From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: 1.18 -> 1.19
Date: Tue, 08 Feb 2022 14:59:48 +0000
Message-ID: <158464.r876164983@nixpkgs.nixlore.dev>
In-Reply-To: <158464@nixpkgs.nixlore.dev>
References: <158464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158464#pullrequestreview-876164983
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems only two packages uses `mupdf_1_17` nowadays:

- jfbview
- k2pdfopt

However the k2pdfopt uses its own embedded source, and uses `mupdf_1_17` derivation only as a base.

Now there doesn't seem to have anything that explicitly depends on `mupdf_1_18` yet, so I am also of the opinion that we should just bump to 1.19 and introduce `mupdf_1_18` only if necessary (e.g.: some package break).
