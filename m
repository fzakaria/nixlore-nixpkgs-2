From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] copyDesktopItems: add new setup-hook
Date: Sun, 29 Nov 2020 03:09:36 +0000
Message-ID: <105151.c735322243@nixpkgs.nixlore.dev>
In-Reply-To: <105151@nixpkgs.nixlore.dev>
References: <105151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105151#issuecomment-735322243
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the alternative would be to change all derivations using the old pattern to just copy the files using `install`, `ln`, or `cp` as some other derivations already do. I do like this solution more.
Either way if there are no new concerns I would like to merge soon since many of the applications I use are broken on master and fixed by this change.
