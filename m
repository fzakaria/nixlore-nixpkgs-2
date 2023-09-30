From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyd configuration is order-sensitive but the order is not being preserved
Date: Sat, 30 Sep 2023 10:22:14 +0000
Message-ID: <258083.c1741734351@nixpkgs.nixlore.dev>
In-Reply-To: <258083@nixpkgs.nixlore.dev>
References: <258083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258083#issuecomment-1741734351
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point, I think I'll add `extraConfig`. Why?
1. Someone will want to save their config (except `ids` section) in raw string format (when moving from another OS).
1. Though your suggestion looks fine to me, it's breaking changes anyway.

Maybe in the future, if there are more advantages in your syntax, we will rewrite the module.
