From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build container with init script
Date: Thu, 20 Jan 2022 10:29:50 +0000
Message-ID: <155839.c1017331196@nixpkgs.nixlore.dev>
In-Reply-To: <155839@nixpkgs.nixlore.dev>
References: <155839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155839#issuecomment-1017331196
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great! Those were always in conflict, but one of them won, by luck of the `imports` order. You really don't want to have anything important depend on that, so I'm glad this was caught, although I wish the experience of catching it would be nicer.

> Maybe this should be mkDefault?

That line does feel like a default.
