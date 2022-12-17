From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Sat, 17 Dec 2022 16:29:29 +0000
Message-ID: <182360.c1356327053@nixpkgs.nixlore.dev>
In-Reply-To: <182360@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#issuecomment-1356327053
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, naive question but, you wrote:
> > [...]
> 
> Does that mean this package provide zero value with respect to its main feature?

This depends on what is considered the main feature, but if the main feature is text-searchable pdf-files, then sadly *yes*.
The original [cups-pdf](https://www.cups-pdf.de) produces rasterized pdfs, thus the resolution is limited by the rasterization when viewed/printed on high-dpi devices.  Even without the possibility to extract text, the pdfs from [CUPS-PDF-to-PDF](https://github.com/alexivkin/CUPS-PDF-to-PDF) are usually vector graphics and ofter require less space.  Depending on the use-case, this certainly can be an improvement (it is for me).
