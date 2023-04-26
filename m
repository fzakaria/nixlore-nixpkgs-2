From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.warpinator: 1.4.5 -> 1.6.1
Date: Wed, 26 Apr 2023 16:34:52 +0000
Message-ID: <228083.c1523724708@nixpkgs.nixlore.dev>
In-Reply-To: <228083@nixpkgs.nixlore.dev>
References: <228083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228083#issuecomment-1523724708
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.6.0 should actually be safer than 1.4.x or 1.2.x even with https://github.com/linuxmint/warpinator/commit/9aae768522b7bbb09c836419893802a02221d663 backported since we finally have measures in isolation (bubblewrap and landlock) I think.

Probably will be more work if we backport to 1.2.x, a WIP to backport it to 1.4.x here: https://github.com/bobby285271/nixpkgs/commits/upd/warpinator-22.11. I guess mint [don't really support 1.2.x](http://packages.linuxmint.com/search.php?release=any&section=any&keyword=warpinator) anymore.

Having some issues when backporting since the patch doesn't cleanly apply, asking upstream as a [pull request](//github.com/linuxmint/warpinator/pull/174).
