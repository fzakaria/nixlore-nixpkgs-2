From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Thu, 23 Mar 2023 09:31:20 +0000
Message-ID: <222236.c1480863037@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#issuecomment-1480863037
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was overly negative sure, but where are the attacks?
Oh the very last bit, I am really sorry for that - you were completely dismissive towards something that seems obvious, I get triggered by that..
(fixed previous comment)

I've reread some of the thread and actually yeah, if the antialiasing is indeed enabled by default and this option (for some reason) disables it, which doesn't make much sense (imo) then yep, probably it should be removed.

Another thing is that `hardware.hidpi.enable` should be a deprecated noop then?
