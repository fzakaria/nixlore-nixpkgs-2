From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Thu, 31 Jul 2025 18:53:31 +0000
Message-ID: <103746.c3141017881@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-3141017881
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there any plan on fixing this?
> 
> Not sure how related it is, but upcoming changes to VT1 might play a role in this/could change the current status: https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/87?u=futile

I haven't been able to test yet but yes, a possible fix in: https://github.com/NixOS/nixpkgs/pull/428972 - [Nixpkgs PR-Tracker #428972 ("nixos/display-managers: tty1 everywhere") progress](https://nixpk.gs/pr-tracker.html?pr=428972)
