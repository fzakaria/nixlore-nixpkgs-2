From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't recompile xmonad.
Date: Mon, 30 Aug 2021 19:20:21 +0000
Message-ID: <133455.c908620518@nixpkgs.nixlore.dev>
In-Reply-To: <133455@nixpkgs.nixlore.dev>
References: <133455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133455#issuecomment-908620518
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think most (all?) tutorials/blogs/discussion I read were about using xmonad that way. I just tried the other way (with services.xserver.windowManager.xmonad.config) but after switching (& rebooting) it complains with the same errors while loading ~/.xmonad/xmonad.hs. It's not supposed to be trying to read that file I think? Removing the file just causes another error.
