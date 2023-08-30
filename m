From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire-pulse: can't load a pulseaudio module
Date: Wed, 30 Aug 2023 12:48:54 +0000
Message-ID: <252260.c1699107259@nixpkgs.nixlore.dev>
In-Reply-To: <252260@nixpkgs.nixlore.dev>
References: <252260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252260#issuecomment-1699107259
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you trying to load an actual Pulseaudio module into pw-pulse? That's not a thing you can do, the two are not ABI compatible, and Pipewire only emulates a certain known list of Pulse modules.

Yes. I didn't know about that.
