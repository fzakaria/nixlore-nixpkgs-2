From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: add `meta.mainProgram`
Date: Thu, 03 Aug 2023 10:08:36 +0000
Message-ID: <246943.c1663707825@nixpkgs.nixlore.dev>
In-Reply-To: <246943@nixpkgs.nixlore.dev>
References: <246943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246943#issuecomment-1663707825
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not going to try to argue here, for me `with ...;` should not exists. I might be extreme, but I found it extremelly confusing everytime I see it.

> _Global_ `with lib;` is bad. _local_ `with lib;` in front of one section that makes a lot of uses of this attrset is fine by all accounts I have heard

Just a remark on this, depending on the contextual scope you're looking at it, a `with lib;` statement can be considered as global.

But ok, I don't want to loose too much time on this, I've reverted the changes, please let's move on.
