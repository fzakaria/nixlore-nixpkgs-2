From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handling of TeX-packages needs abstraction or better documentation
Date: Mon, 05 Oct 2020 08:56:02 +0000
Message-ID: <99592.c703498232@nixpkgs.nixlore.dev>
In-Reply-To: <99592@nixpkgs.nixlore.dev>
References: <99592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99592#issuecomment-703498232
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314 : Thank you for the hint -- still, this is yet another example for the specific solution as already discussed in the problem description. (Which is of course appreciated!) Tomorrow, somebody else might want to install another package, perhaps one where the name of the nix-package is not trivially the CTAN-package name. Thus the request for documentation or a recipe for the generic case.

@veprbl : Well, that was more than 10 years ago, does the reason still apply? That's surely for the TL guys to decide. PDF is an ISO standard now and according to WP it's even "open", whatever that means. And although I am a free SW advocate myself, I'd rather want to leave the decision whether or not someone wants to use a SW package that is under a free license to them, even if this requires proprietary SW as a consequence. But that's a philosophical question that I don't want to entertain here. I will have a look, if there are any free PDF viewers today that would interpret the forms and the Javascript that this package introduces... And if there isn't, I'll make one. Haha, just kidding. That'd be non-trivial. 

Thanks for waiting. A quick search didn't reveal any JS-capable free PDF viewers, but I looked at the WP article on PDF in more detail. There it says (bold by me):

> PDF 1.7, the sixth edition of the PDF specification that became ISO 32000-1, **includes some proprietary technologies** defined only by Adobe, such as Adobe XML Forms Architecture (XFA) and JavaScript extension for Acrobat, which are referenced by ISO 32000-1 as normative and indispensable for the full implementation of the ISO 32000-1 specification. These proprietary technologies are **not standardized** and their specification is published only on Adobe's website.[8][9][10][11][12] Many of them are also not supported by popular third-party implementations of PDF.
> 
> On July 28, 2017, ISO 32000-2:2017 (PDF 2.0) was published.[13] ISO 32000-2 does **not include any proprietary technologies** as normative references.[14] 

That means it remains to be examined, if the 2:2017 release did make the previously proprietary parts open or if they were removed entirely.
