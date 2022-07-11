From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmidecode: 3.2 -> 3.4
Date: Mon, 11 Jul 2022 13:05:06 +0000
Message-ID: <181036.c1180385666@nixpkgs.nixlore.dev>
In-Reply-To: <181036@nixpkgs.nixlore.dev>
References: <181036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181036#issuecomment-1180385666
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think it is my host that is not configured properly. (I just said it) Will fix.
But still, wanted to double check `aarch64`. Just so we are not creating a problem here.
`dmidecode` is used at system initialization, it's used to collect hardware information. Once I had to upgrade `dmidecode` to fix a system that wasn't booting. (Rebooting the system was/is necessary to actually see a problem.)
Anyway, my Raspberry Pi 4 is running fine with the new dmidecode.
I guess we are good.
