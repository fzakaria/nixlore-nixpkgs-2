From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: dynamic inotify watches or higher defaults
Date: Wed, 23 Jun 2021 14:40:05 +0000
Message-ID: <126777.c866896968@nixpkgs.nixlore.dev>
In-Reply-To: <126777@nixpkgs.nixlore.dev>
References: <126777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126777#issuecomment-866896968
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, do you know what harm it would do do raise that limit unconditionally?

And related: Back porting a new default is one thing, but are we sure it’s a good idea to override an existing default for current and future kernels?

---

Edit: For reference I routinely increase `max_user_watches`. I never needed to increase `max_user_instances`.
