From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 99: imagemagick-6.9.11-60: 79 advisories [9.8]
Date: Tue, 16 Mar 2021 08:25:25 +0000
Message-ID: <113454.c800058534@nixpkgs.nixlore.dev>
In-Reply-To: <113454@nixpkgs.nixlore.dev>
References: <113454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113454#issuecomment-800058534
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The refs are all equivalent to the fix used for imagemagick7, usually mentioned in the debian security tracker (found at: https://security-tracker.debian.org/tracker/CVE-NUMBER by replacing the number)

| CVE Number | Refs | Fixed Version |
| -------------- | --- | --- |
| CVE-2016-6520 | Apparently only a problem in Version 7+: https://security-tracker.debian.org/tracker/CVE-2016-6520 | apparently starting at 7.x
| CVE-2017-11449 |  https://github.com/ImageMagick/ImageMagick6/commit/b007dd3a048097d8f58949297f5b434612e1e1a3 and https://github.com/ImageMagick/ImageMagick6/commit/529ff26b68febb2ac03062c58452ea0b4c6edbc1 | 6.9.9-0
| CVE-2017-11450 | https://github.com/ImageMagick/ImageMagick6/commit/948356eec65aea91995d4b7cc487d197d2c5f602 |  6.9.9-0
|  CVE-2019-17540 | according to debian security tracker in 4 commits: https://github.com/ImageMagick/ImageMagick6/commit/b9261b1bce3dbfeecc445e092d207434b41c0752 https://github.com/ImageMagick/ImageMagick6/commit/5a4c9cfb76ee82bda0cd970cc9e58499b09cc137 https://github.com/ImageMagick/ImageMagick6/commit/41399a3414069870071e47680b0bbbe0a283db5d https://github.com/ImageMagick/ImageMagick6/commit/4ba4dc73b7e38bb66c57d457f17ab4aeb9b6bbdc ( https://security-tracker.debian.org/tracker/CVE-2019-17540) | 6.9.10-55
| CVE-2019-17541 | https://github.com/ImageMagick/ImageMagick6/commit/c1a5aa3f4214ad6e4748de84dad44398959014e1 | 6.9.10-55
| CVE-2019-17547 | not present in v6 according to https://security-tracker.debian.org/tracker/CVE-2019-17547 | apparently starting at 7.x | 6.9.10-55
| CVE-2016-8677 | https://github.com/ImageMagick/ImageMagick6/commit/524349d2b3fed7fa0e53de2c908458474eb24418 | 6.9.5-10
| CVE-2016-8862 |  https://github.com/ImageMagick/ImageMagick6/commit/3c9533980a9476caa649de3b248dfefd3f182866, (relevant line has been changed again later for CVE-2016-8866: https://github.com/ImageMagick/ImageMagick6/commit/d94d85622f120f82240921ae7a83a72afcb79ddf) | 6.9.4-0
