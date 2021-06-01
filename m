From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 102: imagemagick-6.9.12-12: 45 advisories [9.8]
Date: Tue, 01 Jun 2021 06:37:10 +0000
Message-ID: <124642.c851862270@nixpkgs.nixlore.dev>
In-Reply-To: <124642@nixpkgs.nixlore.dev>
References: <124642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124642#issuecomment-851862270
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following is list is a WIP. I'll update it until all listed relevant CVEs are at least triaged.

| CVE Number | Refs | CPE Configuration |
| -------------- | --- | --- |
| CVE-2021-20310 | Earliest possible introduction was when adding the affected function; support for ConvertRGBToJzazbz: https://github.com/ImageMagick/ImageMagick/commit/e9b81a65a46977418b474e76726ddc5ab0304774 | 7.0.9-17 up to (excluding) 7.0.11-0 |
| CVE-2021-20311 |  Relevant line in Imagemagick7 https://github.com/ImageMagick/ImageMagick/commit/70aa86f5d5d8aa605a918ed51f7574f433a18482#diff-a571760a6f53d90d5fe78f95995bb98bfb3c81b1f0abb81b6da8877e8906a48fL943 Affected Line in IM6: https://github.com/ImageMagick/ImageMagick6/blob/db13a91f247221866b2041fd9c0a86c453b3f229/magick/colorspace.c#L1010 | Even tho other trackers say IM6 is not affected I believe it is
| CVE-2021-20312 | https://github.com/ImageMagick/ImageMagick6/commit/e53e24b078f7fa586f9cc910491b8910f5bdad2e | 6.9.12-2
| CVE-2021-20313 | https://github.com/ImageMagick/ImageMagick6/commit/e53e24b078f7fa586f9cc910491b8910f5bdad2e | 6.9.12-2
| CVE-2020-27829 | See https://security-tracker.debian.org/tracker/CVE-2020-27829 for all refs | 6.9.11-46
| CVE-2021-20243 | https://github.com/ImageMagick/ImageMagick6/commit/53cb91b3e7bf95d0e372cbc745e0055ac6054745 | 6.9.11-62
| CVE-2021-20244 | TODO, probably not affected or still vulnerable
| CVE-2020-27768 |https://github.com/ImageMagick/ImageMagick6/commit/8c6e86f81968fab1710317d87b00c608108e6a2a | 6.9.10-69
| CVE-2020-27769 | https://github.com/ImageMagick/ImageMagick6/commit/7661113a654c9c822c23a8fb8aa1b021fc7fbe9d | 6.9.10-69
