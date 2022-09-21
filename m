From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: Upgrade tesseract; python3Packages.ocrmypdf: Upgrade tesseract
Date: Wed, 21 Sep 2022 14:38:17 +0000
Message-ID: <192249.c1253807635@nixpkgs.nixlore.dev>
In-Reply-To: <192249@nixpkgs.nixlore.dev>
References: <192249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192249#issuecomment-1253807635
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just check the build log of the docker image. That still uses the `4` version of tesseract. I don't see any issues with using the newer version of tesseract though. Their [Release Notes](https://tesseract-ocr.github.io/tessdoc/ReleaseNotes.html#tesseract-release-notes-nov-30-2021---v500) don't mention any breaking changes, either
