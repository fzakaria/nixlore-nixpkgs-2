From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 10.6.2 -> 10.6.3
Date: Sat, 30 Jul 2022 03:38:07 +0000
Message-ID: <183784.c1200079614@nixpkgs.nixlore.dev>
In-Reply-To: <183784@nixpkgs.nixlore.dev>
References: <183784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183784#issuecomment-1200079614
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 183784` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- paperless-ngx

  7 packages built:

- img2pdf (python310Packages.img2pdf)
- ocrmypdf (python310Packages.ocrmypdf)
- python310Packages.pikepdf
- python39Packages.img2pdf
- python39Packages.ocrmypdf
- python39Packages.pikepdf
- qpdf

The package that failed to build is a Darwin sandbox issue unrelated to this update.
