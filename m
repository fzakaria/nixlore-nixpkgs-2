From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volare: init at 1.8.1.0
Date: Thu, 13 Jul 2023 07:21:47 +0000
Message-ID: <242439.c1633704071@nixpkgs.nixlore.dev>
In-Reply-To: <242439@nixpkgs.nixlore.dev>
References: <242439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242439#issuecomment-1633704071
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

> So basically it's sway with the default layout set to "stacked" instead of "hsplit"?

"tabbed" - but yes, that's the essence of it. There's also some related changes (for example, closing the last tab of a tabbed container no longer makes that container disappear, but replaces it with a static 'placeholder' container), a different set of default keybindings, and some changes to the command logic that go well with this approach. But it's basically sway with some relatively-superficial tweaks, indeed.

> Maybe a screenshot would be helpful.

Yes - documentation still needs a ton of work in general
