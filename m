From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mani cli tool
Date: Tue, 16 Nov 2021 18:47:20 +0000
Message-ID: <146157.c970566141@nixpkgs.nixlore.dev>
In-Reply-To: <146157@nixpkgs.nixlore.dev>
References: <146157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146157#issuecomment-970566141
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> completion doesn’t work

That’s because your bash is configured to not load completion scripts. It works here where I enabled it in fish.

> git needs to be installed

This patch should fix it: http://0x0.st/-RVP.txt (edited the patch, be sure to use the latest!)

Another note, your commits and PR titles should follow the contributing guidelines, so: “mani: init at 0.10.0”
and squash the other package related commit
