From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/jenkins: add `withCli` option
Date: Wed, 05 May 2021 20:59:14 +0000
Message-ID: <121756.c833003242@nixpkgs.nixlore.dev>
In-Reply-To: <121756@nixpkgs.nixlore.dev>
References: <121756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121756#issuecomment-833003242
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made myself the same remark (point 2. of the original PR message), but I guess I did not look hard enough at the content of the `.war` file...

Just checked it, by making sure that the `.war` file version corresponded to the one of my local running instance.
And it's a match: `diff` shows my `curl`-ed and the one extracted from the release source to be the same files!

Closing in favor of #121841 .
