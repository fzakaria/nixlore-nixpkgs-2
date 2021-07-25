From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-socketio_4: drop
Date: Sun, 25 Jul 2021 22:43:12 +0000
Message-ID: <127841.c886268124@nixpkgs.nixlore.dev>
In-Reply-To: <127841@nixpkgs.nixlore.dev>
References: <127841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127841#issuecomment-886268124
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what was the motivation for dropping python-socketio 4 and python-engineio 3?

That versioned attributes aren't allowed within `pythonPackages` and there weren't being used anyway. You can always use a different version through `packageOverrides`.



> I'd also say procedurally it'd be good to tag the maintainer when dropping packages, just as an FYI.

Sorry, you're right.
