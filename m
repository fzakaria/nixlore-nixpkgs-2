From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3x vs Python3xFull # interpreter does not know about replaced/stripped pacakges of minimal python called pkgs.python38
Date: Wed, 13 Jan 2021 07:05:44 +0000
Message-ID: <108840.c759251675@nixpkgs.nixlore.dev>
In-Reply-To: <108840@nixpkgs.nixlore.dev>
References: <108840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108840#issuecomment-759251675
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I trust @FRidh's experience

I trust facts - NOT opinions 

Fact is
- python don't know about the manipulation of original modules 
-- this is a bug 
- size is not an argument (because slim version still can be used and 3.4M will vanish to zero in the majority of projects)
- nixpkgs breaking the semantic standard every developer expects (see e.g. docker's python3.8)

- the was [doubt](https://github.com/NixOS/nixpkgs/pull/19309) about FRidh's "sole" decision from the beginning e.g. from @vcunat 

----

Opinion is
- "Semantics is a part of best practices which is something we’re all still learning about."
-- I cannot feel that he is listening or learning - instead he is blocking : "[No](https://discourse.nixos.org/t/understand-nixpkgs-structure-semantic/10813/4). " "the fat version for no reason" 
-- it is rude when not going in a technical discussion but starting up unobjective with "vat" to stop any communication

"python3Full was at some point non-existent. It should be used in Nixpkgs only when absolutely necessary."
- WHAT are his technical arguments?? I'm open to get convinced if someone could proof it (like I tried it with tests)
- Please post that information directly on the nix website and the nix python pages (be transparent at least)

"can you explain why you are so desperate about the original Python interpreter/ python3Full as its derivative in nixpkgs?"
- FRidh is not reacting at all
