From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.21.2 -> 3.22.1
Date: Fri, 03 Dec 2021 02:24:25 +0000
Message-ID: <147818.c985161417@nixpkgs.nixlore.dev>
In-Reply-To: <147818@nixpkgs.nixlore.dev>
References: <147818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147818#issuecomment-985161417
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try cherry-picking onto `git merge-base master cb292462cfad8f2c8abfec898d590f542ead8309`. But TBH it doesn't really need to be prior to cb292462cfad8f2c8abfec898d590f542ead8309, just not include it, so current master is probably fine.
