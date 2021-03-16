From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 99: imagemagick-6.9.11-60: 79 advisories [9.8]
Date: Tue, 16 Mar 2021 10:56:15 +0000
Message-ID: <113454.c800158754@nixpkgs.nixlore.dev>
In-Reply-To: <113454@nixpkgs.nixlore.dev>
References: <113454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113454#issuecomment-800158754
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

| CVE Number | Refs | Fixed Version |
| -------------- | --- | --- |
| CVE-2016-8866 | (see comment on 8862) https://github.com/ImageMagick/ImageMagick6/commit/d94d85622f120f82240921ae7a83a72afcb79ddf | 6.9.6-6
| CVE-2019-13135 | https://github.com/ImageMagick/ImageMagick6/commit/1e59b29e520d2beab73e8c78aacd5f1c0d76196d | 6.9.10-50
| CVE-2019-13136 | not affected according to https://security-tracker.debian.org/tracker/CVE-2019-13136 | apparently starting at 7.x
| CVE-2020-27766 AND CVE-2020-27774 | https://github.com/ImageMagick/ImageMagick6/commit/052175e4b190598141fbcc64641cd5ee4db3602d according to https://security-tracker.debian.org/tracker/CVE-2020-27766 | 6.9.10-69
| CVE-2016-5842 | https://github.com/ImageMagick/ImageMagick6/commit/070d7f8a59b1516b166826cb25ac5556968dec84 | 6.9.4-10
| CVE-2016-6823 | https://github.com/ImageMagick/ImageMagick6/commit/4c712fd81d382828be99a6f70dac10735506eeb1 | 6.9.10-50
| CVE-2017-9098 | https://github.com/ImageMagick/ImageMagick6/commit/da91a7ccb88da57687cddf762c399f0f64a30da5 | 6.9.8-1

Thanks @erictapen! Depending on my workload I will continue to add informations to more CVEs. It really seems like pretty much all of the listed ones are false alerts.
I would also like to update these CVEs/CPEs on "upstream" if possible because it's a very redundant work already.. I don't like having a separate "whitelist" just because the main DB is lacking information we have. But I don't have a lot of knowledge about the CVE infrastructure (yet) and given the other distribution managers aren't doing it I asssume it's not that easy...
