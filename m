From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: links from manuals to source code
Date: Wed, 13 Jul 2022 11:23:58 +0000
Message-ID: <184982.c1203718565@nixpkgs.nixlore.dev>
In-Reply-To: <184982@nixpkgs.nixlore.dev>
References: <184982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184982#issuecomment-1203718565
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very good points, thank you.

> documentation that addresses user needs and teaching contributors how to find code themselves

Yes. We're actively working on documentation directly addressing user needs. That is outside of this issue's scope though.

My idea to teach contributors how to find code themselves is to provide a clear and obvious way into the code. There are different approaches to this in general. Links are the most obvious thing I came up with, and we can add them right now. Annotating the source tree in the README is another one.

I fully agree that it is not maintainable, and eventually all these things should be derived from the source, not the other way round. But we are resource constrained, and just writing a few things down in a central place already helps, quickly and measurably. It does not have to scale from the start, we just need something helpful at all. Patterns will emerge that can be automated.

> I'd say Nix is contrarian enough as it is, and we don't need to emphasize experimentation in the area of documentation. We just need to catch up to the standard.

I don't think this is about being contrarian or novel, just about delivering solutions that are in demand. Fully agree that catching up to the standard is the way to go, but we need something to work with while on the way there.

> remove all user-focused inline comments from scripts and expressions and replace them by links to the relevant documentation files

I disagree with this specifically, because then you won't have these comments next to the code any more. As long as we don't have a tool from science-fiction where all the data is seamlessly accessible through one homogeneous user interface, we have to place bits of information that belong together next to each other. I'd rather render the comments into a web representation and link back to the source, exactly as we do with `nixpkgs` and NixOS modules already (as you say yourself).

> Advanced users will already have developed the skill to navigate a code base.

We could instead give people an easy way in that does not require them to spend precious time on developing yet another arbitrary skill.

> trying to be effective at improving documentation

That's what we do. Therefore, thanks again for your input and for helping to keep focus.
