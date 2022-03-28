From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Mon, 28 Mar 2022 19:44:11 +0000
Message-ID: <161098.c1081066205@nixpkgs.nixlore.dev>
In-Reply-To: <161098@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#issuecomment-1081066205
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It really isn't flexible at all. Source code means "[the preferred form in which a programmer would modify the program](https://opensource.org/osd)."

Sure that's what the OSI folks like to think, but as far as how the term actually gets used in the real world, people call all sorts of things "Open Source". Documentation and even encyclopedias that are "Open Source" (guess that means the markdown is available and freely licensed?), icon sets that are "Open Source" (perhaps the SVGs or illustrator files are available and freely licensed?), fonts that are "Open Source". And while some might disapprove of such labelling, it seems far more fitting calling those "Open Source" than calling the products in their final form "binaries". Which we'd effectively be doing if we renamed the attribute to something based on the word "binary".

Anyway, I'd really just like to get this to the point where I no longer have to be the implicit umpire of these debates, because there's a limit to how much I care. All I've ever wanted to do is mark packages that just pull in a bunch of `.jar`s from maven or packages that just pull the `.x86_linux.bin` from the web. At every step of the way I've tried to avoid getting sucked into the obscure philosophical corners, but at every step it seemed the only way things were going to move forward is if I:

 - wrote the RFC (initially very much as a deliberate MVP)
 - adopted a more complex scheme for it
 - wrote the implementation
 - wrote the documentation

each of which sucked me deeper into the obscure philosophical corners I don't honestly care that much about, and put me in this weird position of being the tsar over decisions.

It's absolutely fine if people want to have these discussions, but I really don't think I should be the umpire, because really I _just want to be able to mark the obvious cases. It's been over a year._
