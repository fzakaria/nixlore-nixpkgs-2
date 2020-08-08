From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/biboumi: init
Date: Sat, 08 Aug 2020 08:51:12 +0000
Message-ID: <94917.c670846696@nixpkgs.nixlore.dev>
In-Reply-To: <94917@nixpkgs.nixlore.dev>
References: <94917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94917#issuecomment-670846696
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you contacted upstream regarding the systemd hardening?

I just had a quick look to their repo, looks like they're providing several Dockerfile but no contrib systemd service. It could be nice to upstream this set of hardening options and see with upstream whether this is going to break any runtime assumption they have.

To be clear: this would be a nice to have but won't block this PR.

Reviewing a module not having any tests is always a bit tricky. Not having any tests will also make it harder for you to maintain the module on the long run. I do understand though that this module will require both a XMPP server *and* a IRC one to test...

Do you think you could leverage the prosody test and mock the IRC part?
