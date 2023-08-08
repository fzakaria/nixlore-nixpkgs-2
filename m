From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: current system in binfmt.emulatedSystems breaks with Too many levels of symbolic links
Date: Tue, 08 Aug 2023 12:36:57 +0000
Message-ID: <218465.c1669531448@nixpkgs.nixlore.dev>
In-Reply-To: <218465@nixpkgs.nixlore.dev>
References: <218465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218465#issuecomment-1669531448
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just ran into this. This can easily break the boot of a remote system, making it inaccessible.

> We just need to add a simple assertion to fix this.

Yes that would be great.
