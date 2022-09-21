From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: Upgrade tesseract; python3Packages.ocrmypdf: Upgrade tesseract
Date: Wed, 21 Sep 2022 14:22:37 +0000
Message-ID: <192249.c1253786303@nixpkgs.nixlore.dev>
In-Reply-To: <192249@nixpkgs.nixlore.dev>
References: <192249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192249#issuecomment-1253786303
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the OCR with tesseract locally and it constrained itself to ~2.2GB on my desktop machine where it would otherwise have plenty of memory.

Also checked that ocrmypdf is compatible: 

> Tesseract 4.1.1 or later

https://ocrmypdf.readthedocs.io/en/latest/installation.html#requirements-for-pip-and-head-install

I also think we might need to update tesseract in ocrmypdf for this to work.
