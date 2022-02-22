From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: only run iso and boot tests on stable branch
Date: Tue, 22 Feb 2022 08:29:48 +0000
Message-ID: <161070.c1047542396@nixpkgs.nixlore.dev>
In-Reply-To: <161070@nixpkgs.nixlore.dev>
References: <161070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161070#issuecomment-1047542396
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These get useful when your HW isn't well supported in our current default kernel

That is a very good use-case indeed.

> but again, this PR as-is does not stop the tests from running, only from their success blocking the channel.

I see. The suggestion to move ISO generation to some separate channel or cronjob still stands, but I'm not quite sure how to handle that. I'll close this one, as it is indeed not the right way to go.

Thanks for your feedback! :+1:
