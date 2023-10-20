From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: 12.65 -> 12.68
Date: Fri, 20 Oct 2023 18:51:12 +0000
Message-ID: <258383.r1690744073@nixpkgs.nixlore.dev>
In-Reply-To: <258383@nixpkgs.nixlore.dev>
References: <258383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258383#pullrequestreview-1690744073
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mat2` build fails with exiftool 12.68 because of the new `VideoFullRangeFlag` parameter.

Result of `nixpkgs-review pr 258383` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build and are new build failures:

- mat2: plain log <https://termbin.com/dfzg>
- (python310Packages.mat2): log was empty
- mat2.dist: plain log <https://termbin.com/j2fa>
- (python310Packages.mat2.dist): log was empty
- metadata-cleaner: log was empty
- paperless-ngx: plain log <https://termbin.com/j37p>
- python311Packages.mat2: plain log <https://termbin.com/3fto>
- python311Packages.mat2.dist: plain log <https://termbin.com/ibrv>

33 packages built:

- exiftool (perl538Packages.ImageExifTool)
- exiftool.devdoc (perl538Packages.ImageExifTool.devdoc)
- fgallery
- gcstar
- hugin
- img2pdf (python310Packages.img2pdf)
- img2pdf.dist (python310Packages.img2pdf.dist)
- manga-cli
- megapixels
- ocrmypdf (python310Packages.ocrmypdf)
- ocrmypdf.dist (python310Packages.ocrmypdf.dist)
- pdfarranger
- pdfarranger.dist
- perl536Packages.ImageExifTool
- perl536Packages.ImageExifTool.devdoc
- phockup
- photofield
- photoprism
- pict-rs
- pict-rs_0_3
- recoll (python310Packages.recoll)
- python311Packages.img2pdf
- python311Packages.img2pdf.dist
- python311Packages.ocrmypdf
- python311Packages.ocrmypdf.dist
- python311Packages.recoll
- rapid-photo-downloader
- rapid-photo-downloader.dist
- shutter
- styx
- styx.lib
- styx.themes
- timelapse-deflicker
