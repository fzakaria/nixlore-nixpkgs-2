From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Thu, 05 Sep 2024 17:04:33 +0000
Message-ID: <249364.c2332233912@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2332233912
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * how long have you been running espanso like this? Just since my post above or previously as well?

Umm… I've had it running on and off for most of the last year, iirc. In the past I did run in to some issues around espanso showing a rainbow screen, so I had to locally bump the version for that. When it's not working in NixOS as a service I've just keep a `espanso worker` running in a terminal.

> * have you been an espanso user on non-NixOS systems? If so, have you found any differences in how it functions with this setup?

Sorry, only NixOS

> * have you noticed whether or not espanso can pick up changes to its config with this configuration?

No, it doesn't currently pick up change to the config files. I don't change them very often though. It also doesn't pick up when I put in another keyboard. In both cases I just `systemctl --user restart espanso`.

Not saying my solution is the best solution or anything. Just posting it as a workaround for people. One thing that _would_ be nice to have in the module would be have an easy way to add things to the path. It took me a bit to figure out why my `type: shell` ones weren't working. (Or at the very least adding `bash` to the package)
