From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-beta: 5.0-17269 -> 5.0-17995
Date: Thu, 12 Jan 2023 22:53:30 +0000
Message-ID: <210428.c1381082076@nixpkgs.nixlore.dev>
In-Reply-To: <210428@nixpkgs.nixlore.dev>
References: <210428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210428#issuecomment-1381082076
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the issue is Nixpkgs' `minizip-ng`, then?

I don't think so, the minizip-ng repo installs "minizip.pc", not "minizip-ng.pc". Probably deliberately, for transparent compatibility with pre-existing minizip users?
