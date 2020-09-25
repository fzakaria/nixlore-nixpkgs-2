From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Fri, 25 Sep 2020 15:55:04 +0000
Message-ID: <98316.c699009409@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-699009409
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Addressed some TODOs in the project. As for SOF / UCM support (#98470) I only tested the build to work, but I don't know if it'd actually work for those laptops' users.

Yep,  thanks perfect :+1: 

> As for this card, the last commit I pushed (e3c6822) should do it, but we should set the libexecdir? (@worldofpeace )

I wanted to check what @jtojnar thought about https://github.com/NixOS/nixpkgs/projects/30#card-45843182.

> As for gnome-tweaks BTW, it seems they have not tagged a new release at https://gitlab.gnome.org/GNOME/gnome-tweaks/-/tags and the master branch still looks like another meson project. (In response to this card)

Yeah, not sure about that (might check the ML?), but using `buildPythonApplication` could still be done.
