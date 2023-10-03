From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Tue, 03 Oct 2023 11:19:57 +0000
Message-ID: <242009.c1744756763@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1744756763
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, so the KWin part just doesn't work, so I've tried to minimize the change to just be Weston.

How is that happened? I patch nixpkgs with the changes I proposed for this and sddm wayland works just fine with kwin.

> It's missing support for things like DPMS

Is this a typo? KWin is advanced while Weston is basic.

> and it's just diverging from upstream for ... what exactly?

For proper functionality. I bet there will be a lot of problems with Weston.
