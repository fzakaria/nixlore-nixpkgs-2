From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Fri, 18 Feb 2022 17:47:25 +0000
Message-ID: <102547.c1044909278@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1044909278
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you used to run a pure JACK setup and is missing that barebones Pro Audio feel where arbitrary desktop applications or bluetooth devices can't get in your way willy-nilly, we now have just the thing for you:

#160482 simplifies running pipewire without a session manager, i.e. applications have to connect themselves manually to souncards or you have to do it with pw-link or a patchbay. OP is updated with example config for such a setup (TLDR: disable both media-session and wireplumber and you're set).
