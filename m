From: "jdnixx" <jdnixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added tappingDrag to libinput touchpad options
Date: Fri, 13 Aug 2021 01:54:15 +0000
Message-ID: <128851.c898099563@nixpkgs.nixlore.dev>
In-Reply-To: <128851@nixpkgs.nixlore.dev>
References: <128851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128851#issuecomment-898099563
X-GitHub-Login: jdnixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it really add that much latency? So it's been like that this whole time? I thought it might've just been my imagination that the touchpad never really felt... "100%" on this machine compared to say windows.

This would be a heck of a welcome change especially now that the recent plasma 5.22 update cut off access to, I guess imperatively, configuring the touchpad:

![image](https://user-images.githubusercontent.com/24235975/129293828-d4a93980-7406-4692-b5f2-591e35b37d37.png)



EDIT: WOW @heisenberg33 you were not kidding about the latency. I just manually hacked TappingDrag to be off with `...libinput.touchpad.additionalOptions` and the tap-click is so much more responsive now. I just tested it between both configurations and it's night and day. I actually can't believe I never thought about this before and dealt with that bit of delay up till now.
