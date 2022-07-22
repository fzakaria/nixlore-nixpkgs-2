From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Fri, 22 Jul 2022 12:04:15 +0000
Message-ID: <181963.c1192502787@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#issuecomment-1192502787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe @SuperSandro2000 also have comments as @SuperSandro2000 seemed to have once attempted to use ble.sh with NixOS.

I am using it right now but I just cloned the repository.

> I made this derivation first for the latest unstable ble.sh not v0.3.3, and downgraded it afterwards. v0.3.3 does not require git, but I left it on purpose to make it easier to upgrade. Those who want to use the latest version can override it with ease.

I would recommend to not package the latest stable but unstable. We also don't want to keep compatibility code for a version thats two years old. Also upstream would likely not take any bug reports for that old version and I already reported a handful of bugs and I am barely using its full potential. 

---

> I didn't noticed of #160857. I wish I had found it; it might sped up my work.

Thats a very default file which should only save you a few minutes at best.

---

> It is right that I mixed up tabs and spaces, but it is intended. Here-document requires tabs.

It does not. It also works with spaces. 

> Can I just ignore the failing test?

nope
