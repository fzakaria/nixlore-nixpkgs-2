From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 01 Sep 2023 11:08:32 +0000
Message-ID: <251687.r1606711434@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#pullrequestreview-1606711434
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TL;DR: it works!

Great!
I also had to update a few documents but I was logged in so it was transparent to me, it's good to know that anonymous users can't do it -- I'll write it in the release notes

> Another thing to note: here's the report of the /checkup endpoint of my instance:

sounds coherent with what I have.
My instance has registration disabled so it's not showing the privacy policy etc, but I have an error on a check that only works with registration enabled + the same warnings about support tab etc.
Support tab requires some setup on the server I haven't looked at, that'll probably require some adjustment if someone wants it to work.


I'm a bit out of time for today but to recap:
- I'll adjust the few comments I replied about just now
- What do you think about nginx? I'd tend to keep the assert but make services.cryptpad.nginx default to services.nginx.enabled?

Anything else?
I'll find some time to update this tomorrow
