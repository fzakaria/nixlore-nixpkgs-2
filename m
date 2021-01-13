From: "domust" <domust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Wed, 13 Jan 2021 18:46:04 +0000
Message-ID: <101864.c759644854@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-759644854
X-GitHub-Login: domust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that I've hit this issue: https://github.com/NixOS/nixpkgs/issues/97305
That's why I'm having problems booting the vm and the password seems not to work.

Deleting the qcow2 image solves the problem.
After booting new vm and logging in I've found `nordvpn` in `PATH`, but the `systemctl status nordvpnd` reported that service is dead. Thanks again @chuahou
