From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-socketio_4: drop
Date: Sun, 25 Jul 2021 19:42:47 +0000
Message-ID: <127841.c886248381@nixpkgs.nixlore.dev>
In-Reply-To: <127841@nixpkgs.nixlore.dev>
References: <127841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127841#issuecomment-886248381
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda what was the motivation for dropping python-socketio 4 and python-engineio 3?  Note that the major version is tied to the protocol version, so if one wants to talk to a Socket.io 3.x or 4.x server, you have to use these versions and can't upgrade to python-socketio 5.x.  I can just put these in my NUR of course, but was maintaining them here in case others found them useful.

I'd also say procedurally it'd be good to tag the maintainer when dropping packages, just as an FYI.
