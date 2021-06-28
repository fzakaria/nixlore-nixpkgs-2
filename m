From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shared-mime-info: fix cross build
Date: Mon, 28 Jun 2021 21:14:10 +0000
Message-ID: <128553.c870046891@nixpkgs.nixlore.dev>
In-Reply-To: <128553@nixpkgs.nixlore.dev>
References: <128553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128553#issuecomment-870046891
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7d2f10e8d5202691ae9a78107511c2e63e156aaa is left as a separate commit because it should probably be reverted after merge (in staging because of the chaos it causes)

@ofborg build pkgsCross.raspberryPi.shared-mime-info
