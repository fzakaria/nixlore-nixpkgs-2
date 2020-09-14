From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bcrypt: use 3.1.x for python older than 3.6
Date: Mon, 14 Sep 2020 22:22:20 +0000
Message-ID: <97996.c692344867@nixpkgs.nixlore.dev>
In-Reply-To: <97996@nixpkgs.nixlore.dev>
References: <97996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97996#issuecomment-692344867
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, in that example, it is bcrypt's reverse dependency (home-assistant) breaking compatibility with it, so it makes sense to override it there. The reason for this patch is that bcrypt itself, not it's user, is dropping compatibility with python < 3.6, so anything requiring bcrypt on python2 will have to use this version, so I thought it made sense to have a more general patch. I can make the PRs for mysql-workbench, syncthing-gtk, (poretools?) if this gets closed.
