From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Handling of TeX-packages needs abstraction or better documentation
Date: Sun, 04 Oct 2020 21:01:32 +0000
Message-ID: <99592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99592
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a new Nixos-user I find the relevant section for Texlive in the Nixos-Manual (https://nixos.org/manual/nixpkgs/stable/#sec-language-texlive) perplexingly complicated. At the same time, the Wiki at https://nixos.wiki/wiki/TexLive is horribly sparse.

Let me lay out the use-cases that I personally have. As a long-time TeX-user I have a accumulated a variety of documents that use various packages. My ability to process them is like a test-bed to see if Nixos is for me.

E.g.
https://ctan.org/pkg/memoir (which is in TL)
https://ctan.org/pkg/acrotex (which is not in TL)

Although memoir is contained in TL, it cannot be found using https://search.nixos.org/packages?query=memoir.
Thus it remains unclear what to do to install the memoir-package. I think installing Texlive-full, just to be sure is not a nice solution.

The package acrotex is not in TL (although the license seems to be a free one, I guess: The LaTeX Project Public License).
I have no clue how to adapt the recipe in the manual (15.22.2) to install it. 

What I am looking for is 

(a)    documentation that explains the usage of CTAN packages generically or
(b)    wrapper functions for CTAN-package inclusion.

for the three use-cases:
- I want to use a self-made (self-hosted) package (=tex-package/sty)
- I want to use a package from Texlive (and probably on CTAN) that is not in nixpkgs
- I want to use a package that is on CTAN, but not in Texlive

In the forums the typical response to these types of request is: Here is a link to the derivation that I made for this other package, you can adapt it to your use-case. 

I kindly request (a) or (b) from the Texlive maintainers of nixpkgs. I am happy to assist with testing; though no Nix-skills available on my end.

@veprbl
@Mathnerd314 
 
#287

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99592
