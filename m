From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokodon: init at 22.11.2
Date: Thu, 22 Dec 2022 21:13:08 +0000
Message-ID: <170466.c1363346039@nixpkgs.nixlore.dev>
In-Reply-To: <170466@nixpkgs.nixlore.dev>
References: <170466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170466#issuecomment-1363346039
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer see also https://github.com/NixOS/nixpkgs/pull/203865 for the Plasma Mobile gear update, which includes the kirigami-addons update. (I totally forgot to self-merge that after a small while without reviews...)

Though uh... if I had seen this beforehand, I would have reviewed and suggested some things.

This is an app that is part of Plasma Mobile gear, and as such should(?) be packaged with the Plasma Mobile gear. This gives it "free" updates every time Plasma Mobile gear updates.

I hate throwing away work that's been done in genuine earnest. I'll take some time and review more carefully, and see if we can splice your package init within the Plasma Mobile gear package set.
