From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: init at 15.0.1 + scenic-view: init at 11.0.2
Date: Tue, 26 Jan 2021 19:20:39 +0000
Message-ID: <110398.c767769958@nixpkgs.nixlore.dev>
In-Reply-To: <110398@nixpkgs.nixlore.dev>
References: <110398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110398#issuecomment-767769958
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing, it seems that due to javafx using gtk adding gappsWrapperArgs to the wrapper might be necessary. On my system this seems to be propagated somewhere in my system environment, so I cannot really tell if this is sufficient.

Just for reference, are you running on nixos or on a different distribution? I'm testing on nixos-unstable with i3 as a window manager (usually I'm the one with the missing desktop environment variables :D).

I only added the hook for scenebuilder, it might be also needed for scenic-view.

Another problem I've noticed is that font selection dialogs do not work, I get "Several fonts have same family and style". But I suspect that this is not really packaging related.
