From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage1: run fsck on battery too
Date: Sun, 19 Dec 2021 20:45:53 +0000
Message-ID: <151156.c997458561@nixpkgs.nixlore.dev>
In-Reply-To: <151156@nixpkgs.nixlore.dev>
References: <151156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151156#issuecomment-997458561
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think one of the referenced issues just said that if you are not at home (so on battery) you don't want to wait for the fsck if you e.g. want to show somebody something so I think charge level wasn't even an argument

Yeah, I didn't make this clear enough: *if the feature is still desired* by some maintainers, and they block this change. I personally agree with the change.
