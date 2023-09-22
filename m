From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Fri, 22 Sep 2023 11:20:08 +0000
Message-ID: <216245.c1731252644@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1731252644
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed the segfault as well now. I don't know what causes it, but it's registering the model at least.

> Howdy complains that the hotkey module is missing the python module `keyboard`

Added.

> Also, I was trying to open the program from the desktop icon but it's not opening. In the `journalctl`, it says "the command could not be found"

I've hardcoded the path in the desktop file. You may have to check whether a PolKit authentication agent is running.
