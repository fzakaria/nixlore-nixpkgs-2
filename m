From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: 12.65 -> 12.68
Date: Mon, 23 Oct 2023 01:00:05 +0000
Message-ID: <258383.r1691557685@nixpkgs.nixlore.dev>
In-Reply-To: <258383@nixpkgs.nixlore.dev>
References: <258383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258383#pullrequestreview-1691557685
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, failures seem unrelated to the exiftool bump.

Result of `nixpkgs-review pr 258383` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- photofield
- rapid-photo-downloader
- rapid-photo-downloader.dist

  37 packages built:

- digikam
- exiftool (perl538Packages.ImageExifTool)
- exiftool.devdoc (perl538Packages.ImageExifTool.devdoc)
- fgallery
- gcstar
- hugin
- img2pdf (python311Packages.img2pdf)
- img2pdf.dist (python311Packages.img2pdf.dist)
- manga-cli
- mat2 (python311Packages.mat2)
- mat2.dist (python311Packages.mat2.dist)
- megapixels
- metadata-cleaner
- ocrmypdf (python311Packages.ocrmypdf)
- ocrmypdf.dist (python311Packages.ocrmypdf.dist)
- paperless-ngx
- pdfarranger
- pdfarranger.dist
- perl536Packages.ImageExifTool
- perl536Packages.ImageExifTool.devdoc
- phockup
- photoprism
- pict-rs
- pict-rs_0_3
- python310Packages.img2pdf
- python310Packages.img2pdf.dist
- python310Packages.mat2
- python310Packages.mat2.dist
- python310Packages.ocrmypdf
- python310Packages.ocrmypdf.dist
- python310Packages.recoll
- recoll (python311Packages.recoll)
- shutter
- styx
- styx.lib
- styx.themes
- timelapse-deflicker

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
