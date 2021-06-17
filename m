From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 102: imagemagick-6.9.12-12: 45 advisories [9.8]
Date: Thu, 17 Jun 2021 14:45:52 +0000
Message-ID: <124642.c863302945@nixpkgs.nixlore.dev>
In-Reply-To: <124642@nixpkgs.nixlore.dev>
References: <124642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124642#issuecomment-863302945
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've briefly looked if it is possible to manually craft image files to prove if e.g. `CVE-2021-20244` still applies for the newest imagemagick6 version but I think I'd have to dive rather deep into Imagemagick/some kind of image file type and IMO it's better to invest that effort into triaging other tickets.

Therefore I've contacted the NIST to fix at least the other CVE's listed. The two still open CVEs are probably actual exploitable vulnerabilities which either should be patched ( `CVE-2021-20311` , I might look into that some other time) or proven to not affect Imagemagick6 by e.g. a custom image which exploits the bug (I don't see another way to really "prove" to NIST that Imagemagick6 isn't affected).

@ckauhaus you can at least tickmark all the CVE's for which I have a proposal in the table. :)
