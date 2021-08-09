From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Mon, 09 Aug 2021 01:36:32 +0000
Message-ID: <130380.c894901655@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-894901655
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the commit message is a bit messy. maybe leave the ! away

I will squash all these commits when I am done. Maybe I will use the jtojnar way `fixup! xxx: xxx -> xxx`.

EDIT: Just found upgrade of pantheon.elementary-videos is included in other PRs, I will fix that later.

> is it a nixos specific issue?

Yes, I think our `localedir` is not respected by their code.

> how can i reproduce the issue you try to fix?

By changing `defaultLocale` to `zh_CN.UTF-8` or something else in your NixOS configuration, open a random Pantheon app, and you will find that the displayed language is English and not the language you set in `defaultLocale`.
