From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE's Mouse Settings Lost in unstable-small
Date: Fri, 06 Aug 2021 19:38:36 +0000
Message-ID: <132890.c894478713@nixpkgs.nixlore.dev>
In-Reply-To: <132890@nixpkgs.nixlore.dev>
References: <132890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132890#issuecomment-894478713
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated nixos-unstable and I also am experiencing the same problem

Edit: for anyone interested, I use the mouse settings primarily to switch the my primary and secondary mouse buttons. As a temporary fix, I used `xinput` to swap the buttons using the following steps
1) Run `xinput list` to find your device id.
2) Run `xinput test <id>` to observe the buttons you would like to swap. In my case (i dont know if this is true in general), it was buttons 3 and 1.
3) Run `xinput --set-button-map <id> 3 2 1 4 5 6` (I'm also not sure if numbers after the third are necessary)
