From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phosh: 0.12.1 -> 0.13.1
Date: Thu, 12 Aug 2021 03:25:56 +0000
Message-ID: <133559.c897320586@nixpkgs.nixlore.dev>
In-Reply-To: <133559@nixpkgs.nixlore.dev>
References: <133559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133559#issuecomment-897320586
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @zhaofengli.

> Notable changes include the ability to accept incoming phone calls on the lockscreen (I have not tested this; requires calls >= 41.alpha)

Tested and working, despite me running calls 0.3.1.

Steps to reproduce:
1. Lock screen on pinephone
2. Call your pinephone from another phone.
3. Hear pinephone ringing.
4. Press power button on pinephone to wake up display.
5. See the calls app. Hang up.
6. Observe that the lockscreen is still up.

Yesterday (prior to using this PR) I received a call and, as usual, had to unlock to be able to answer the call.

> the switch to logind to control torch brightness

Tested and working.
