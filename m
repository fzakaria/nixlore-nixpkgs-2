From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Wed, 06 Apr 2022 12:31:59 +0000
Message-ID: <157178.c1090213783@nixpkgs.nixlore.dev>
In-Reply-To: <157178@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#issuecomment-1090213783
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Linphone developer here. Thank you so much for your work on this! I have tested some features functional but am still getting segfaults with many other things.

Do you know how I could build a debug version (ideally also with sanitizer) so I could investigate and fix the issues?

Tested functional:
- unregistered video & audio call
- sending unencrypted chat message

Segfaulting:
- connecting to a sip.linphone.org account
- receiving a message (that one is *a bit* of a problem)

---
Context:
I have been using NixOS personally for a few years, and recently got hired as a developer on the Linphone project. I would now want to use NixOS on my work computer, and obtained permission from my employer to work on fixing Linphone on NixOS (though as a low priority task).

I have built the Linphone desktop app on Ubuntu as part of my work, and have written some basic nix-shell environments for myself, but don't know the tips and tricks of full-blown nixpkgs derivations (yet).
