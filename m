From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: don't build all supportedLocales by default
Date: Sun, 26 Jun 2022 15:09:29 +0000
Message-ID: <177318.c1166560038@nixpkgs.nixlore.dev>
In-Reply-To: <177318@nixpkgs.nixlore.dev>
References: <177318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177318#issuecomment-1166560038
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This broke any custom `extraLocaleSettings` (like `LC_PAPER` or `LC_TIME` etc.).
> 
> Presumable only when they are set to something other than your display language?

That's their only use, yes.  They default to the display language, so you don't need the override if it's the same.
