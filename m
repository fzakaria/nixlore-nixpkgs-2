From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cq-editor aborts when started
Date: Tue, 28 Jul 2020 10:42:57 +0000
Message-ID: <93956.c664967855@nixpkgs.nixlore.dev>
In-Reply-To: <93956@nixpkgs.nixlore.dev>
References: <93956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93956#issuecomment-664967855
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @rowanG077, unfortunately I can't reproduce on my machine from master (f52e3212cb43eabc59a2fe5b026ebd7869411604). 

I should point out that I'm on Wayland (Sway window manager), but I still run CQ-Editor with `QT_QPA_PLATFORM=xcb cq-editor`. 

Are you able to `git bisect` nixpkgs and figure out when your version broke? 

If bisecting doesn't show anything, then running `QT_DEBUG_PLUGINS=1 cq-editor` might tell us something more. For comparison I've attached a log from my machine. 
[log.txt](https://github.com/NixOS/nixpkgs/files/4987742/log.txt)
