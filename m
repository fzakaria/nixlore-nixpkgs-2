From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon greeter crashes since NixOS 21.11 upgrade
Date: Tue, 25 Jan 2022 09:49:25 +0000
Message-ID: <151609.c1020998912@nixpkgs.nixlore.dev>
In-Reply-To: <151609@nixpkgs.nixlore.dev>
References: <151609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151609#issuecomment-1020998912
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find myself run into this issue after adding and testing a fix for #156456 (and I can always reproduce the issue on both fresh VM and my physical machine as soon as I change the accent color and do a reboot), I think I will do a revert for now (and backport to 21.11) as the relavent part has been updated in the port to GTK 4 pull request.
