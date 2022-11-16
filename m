From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, thunderbird, librewolf: Enable wayland support by default
Date: Wed, 16 Nov 2022 15:44:14 +0000
Message-ID: <201359.c1317224282@nixpkgs.nixlore.dev>
In-Reply-To: <201359@nixpkgs.nixlore.dev>
References: <201359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201359#issuecomment-1317224282
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the thing is, we *could* severely degrade UX by enabling wayland. You and I are comfortable with that but some of our users wouldn't even know that the terrible bug they just experienced could have been caused by wayland being enabled or that that's even the case.

I don't think Mozilla will be coming after us in any capacity if we did a minor thing like this (even if they'd rather we didn't) but, as a packager, it's a general courtesy to follow upstream projects explicit UX decisions wherever possible.  

Fedora stoke a nice balance I think but, from Mozilla's perspective, they'd probably rather have us keep it the way it was (convenient yet explicit wayland opt-in).
