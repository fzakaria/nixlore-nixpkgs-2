From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] [treewide]: drop some packages that have been broken for over a year
Date: Tue, 29 Dec 2020 22:34:22 +0000
Message-ID: <106625.c752264568@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625#issuecomment-752264568
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I did the searches, here are my results:

Someone already wanted to drop `jamomacore` and `i-score` in #104446, there was some debate, apparently there's an active fork of i-score which will have a release. We might want to keep it around, but we might also just want to re-init that, depending on how similar the packaging will be.

Somebody noticed that `natron` was marked as broken and opened #103029, so we know there's someone who uses this. 
They appear to be using the flatpak version now. We might want to look into fixing this one.

`monodevelop` was reported as broken in #35211 and the reporter "spent ~4h trying to bump to 7.3.3.17" in February of 2018. The only response they got were one ":thumbsup:".

Someone tried to bump `opensmt` in #102421 in November, so we might not want to drop that. On the other hand, this was broken since 2014 and @freezeboy does not seem like he actually plans on using it. Are you?

The `openmvs` build was fixed and the package was bumped in #98134, which is waiting for review.


I hope I haven't missed anything. I have not done anything with these findings yet.

Edit: I forgot about #54383, which tries to fix `openmodelica`, but has been WIP since January of 2019.
