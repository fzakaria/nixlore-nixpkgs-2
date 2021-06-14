From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wled: 0.4.4 -> 0.5.0
Date: Mon, 14 Jun 2021 19:38:59 +0000
Message-ID: <126319.c860942061@nixpkgs.nixlore.dev>
In-Reply-To: <126319@nixpkgs.nixlore.dev>
References: <126319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126319#issuecomment-860942061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> B) There are hundreds of Home Assistant dependencies you guys don't ship at this moment. An active example of this is PR #126047, which adds another package of mine, which has been a dependency for 1,5 years already. Yet, you have been able to ship without.

We are working on this and because of the amount of packages we won't be done for a while. Users of home-assistant on NixOS need to be aware of this and watch their logs closely.

> Considering the actions taken by members of this project, I would find it more than fitting and respectable to honor my request to remove my packages from your indexes.

We have considered your request and came to the conclusion to include your packages anyway as we want to ship a as complete as possible home-assistant experience. We do not ask for official upstream support or plan to be an official distribution method right now or any time near the future.

> have been raiding the Home Assistant forums (my own home / I'm a maintainer of FYI) and other resources to public shame me.

We do not intent to publicly or privately shame or harass anyone. This behavior is not acceptable and does not align with our community values. We try our best to be a welcoming community for everyone but we obviously do not achieve that all the time. I am sorry how this all went down and I honestly hope that the future will be better.

If you happen to get any support requests by NixOS please tell them to not report bugs to you but us instead. We will evaluate the bug and if we come to the conclusion that it is not the fault of the non standard NixOS packaging or outdated/mismatched libraries we will think about forwarding it upstream with a good error description or a PR if we could fix it ourselves.

Edit:

We are also continuously discussing this and there may or may not be posted an official statement in the next days.
