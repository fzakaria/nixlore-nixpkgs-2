From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: remove build references from cross compiles
Date: Mon, 09 May 2022 20:48:04 +0000
Message-ID: <138580.c1121566700@nixpkgs.nixlore.dev>
In-Reply-To: <138580@nixpkgs.nixlore.dev>
References: <138580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138580#issuecomment-1121566700
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, that was quick. This broke some things (libXklavier, dbus-glib) so I'm gonna revert this. Needs to be fixed in another way (maybe patchShebangs can already do a lot?). I think these tools also sometimes _need_ to run on the build platform, so it's no surprise they refer to the tools there.
